module safiya_addr::Crowdfunding {
    use aptos_framework::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;
   
    struct Project has store, key {
        total_funds: u64,  
        goal: u64,         
    }
   
    public fun create_project(owner: &signer, goal: u64) {
        let project = Project {
            total_funds: 0,
            goal,
        };
        move_to(owner, project);
    }
   
    public fun contribute_to_project(contributor: &signer, project_owner: address, amount: u64) acquires Project {
        let project = borrow_global_mut<Project>(project_owner);
       
        let contribution = coin::withdraw<AptosCoin>(contributor, amount);
        coin::deposit<AptosCoin>(project_owner, contribution);
      
        project.total_funds = project.total_funds + amount;
    }
}
