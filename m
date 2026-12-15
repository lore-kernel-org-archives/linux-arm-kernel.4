Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C42606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JR6vBqEQ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b7IuqND6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Cm+zqRKnWzjFYgHEA3EcGfCW4qqPfzCQ2bNFUA/J6p0=; b=JR6vBqEQlsKdBfGsTUhiQ50Sv+
	7P0kTs7v4qaO8RxqnlGzaWGjj/IX3gygZ6TAUqp/nWldv5ZdKl3R85HRp8Qsg8hsDRlVzElxCCtIV
	qnzS37raIn8W+kvRwmoK1vEwBX4KFrsg2E6KrYByLJgEXLI0x5Lhi7FsUbExNqcqCJe3S9B2WYLB+
	o4ecyUOY3JPWkATs/15MGOQ4xY7VGYTZH3G+etnSDopPsyHVU6Y0C7yXt85W/vo+EZiFxkdE7zKaE
	bZfZdG4/R0paxSAO7isZGicXEB5WfHRvsQJcJrdnYqYJzgR2mL4OO3cdYjsP0u9aEsreToHKhbyBG
	qy1McKxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbjy-0000000BoqX-2fyh;
	Tue, 15 Dec 2026 23:15:26 +0000
Received: from mgamail.intel.com ([198.175.65.19])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbjv-0000000Boq8-2rOw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:15:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797376524; x=1828912524;
  h=date:from:to:cc:subject:message-id;
  bh=Cm+zqRKnWzjFYgHEA3EcGfCW4qqPfzCQ2bNFUA/J6p0=;
  b=b7IuqND6A1/DDwCT9djj2O820+RgdNlx5roVUhbVvYAFUGcSSXgDFZth
   BCNb2DumHBYZVyeLj/wqlZgzWSztTUiwBxcRNDU/CDjN6WOYQjYw/J55k
   hOUpVuQsPV6u9x4x4w8o2sAYNzLbDESt5ScrsEq1KuZsPMEloz7hn2t3A
   YauGEAfstghrgFGzvr6Cw5rkXsT124IZ1vlhjco9qe3w08n5SE2fBnZ5O
   9mRe9q9+HsheunTyH3oEy8kNT/fBIf3mrnFPif/LtQXUgaGJsW5KDEMrs
   N2UJ+p7rg6dIYYnHClqf5vPC60ZbDp2d3F4QDL8V7pnBgyJnAIKprjb+n
   g==;
X-CSE-ConnectionGUID: q4fQB8+uST2c8vjw2vazug==
X-CSE-MsgGUID: M+B1Lgj+TxCchLBLYVea+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6525483"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6525483"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 15:15:23 -0800
X-CSE-ConnectionGUID: Jjnd22qjROu3sK0wIvA8OA==
X-CSE-MsgGUID: HPD2Ns/wR3qQIrrx35ALpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="19148589"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 15 Dec 2026 15:15:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdbjq-000000003Rh-3MaS;
	Tue, 15 Dec 2026 23:15:18 +0000
Date: Wed, 16 Dec 2026 00:14:22 +0100
From: kernel test robot <lkp@intel.com>
To: Marc Zyngier <maz@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org
Subject: [arm-platforms:kvm-arm64/simplify-wfi 5/5]
 arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a
 C2x extension
Message-ID: <20261216000948.iv4RbxIr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_151523_778528_4DCC3FEC 
X-CRM114-Status: GOOD (  10.86  )
X-Spam-Score: -5.9 (-----)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/maz/arm-platforms.git kvm-arm64/simplify-wfi
head:   20c032bb84da40c393d5859c9254f61d78276ee5
commit: 20c032bb84da40c393d5859c9254f61d78276ee5 [5/5] KVM: arm64: vgic: use a common KVM_REQ_RELOAD_GIC request
config: arm64-randconfig-2003-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216000948.iv4RbxIr-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216000948.iv4RbxIr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216000948.iv4RbxIr-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> arch/arm64/kvm/arm.c:1302:4: warning: label at end of compound statement is a C2x extension [-Wc2x-extensions]
    1302 |                         }
         |                         ^
   1 warning generated.


vim +1302 arch/arm64/kvm/arm.c

  1254	
  1255	/**
  1256	 * check_vcpu_requests - check and handle pending vCPU requests
  1257	 * @vcpu:	the VCPU pointer
  1258	 *
  1259	 * Return: 1 if we should enter the guest
  1260	 *	   0 if we should exit to userspace
  1261	 *	   < 0 if we should exit to userspace, where the return value indicates
  1262	 *	   an error
  1263	 */
  1264	static int check_vcpu_requests(struct kvm_vcpu *vcpu)
  1265	{
  1266		if (kvm_request_pending(vcpu)) {
  1267			if (kvm_test_request(KVM_REQ_VM_DEAD, vcpu))
  1268				return -EIO;
  1269	
  1270			if (kvm_check_request(KVM_REQ_SLEEP, vcpu))
  1271				kvm_vcpu_sleep(vcpu);
  1272	
  1273			if (kvm_check_request(KVM_REQ_VCPU_RESET, vcpu))
  1274				kvm_reset_vcpu(vcpu);
  1275	
  1276			/*
  1277			 * Clear IRQ_PENDING requests that were made to guarantee
  1278			 * that a VCPU sees new virtual interrupts.
  1279			 */
  1280			kvm_check_request(KVM_REQ_IRQ_PENDING, vcpu);
  1281	
  1282			/* Process interrupts deactivated through a trap */
  1283			if (kvm_check_request(KVM_REQ_VGIC_PROCESS_UPDATE, vcpu))
  1284				kvm_vgic_process_async_update(vcpu);
  1285	
  1286			if (kvm_check_request(KVM_REQ_RECORD_STEAL, vcpu))
  1287				kvm_update_stolen_time(vcpu);
  1288	
  1289			if (kvm_check_request(KVM_REQ_RELOAD_GIC, vcpu)) {
  1290				/* The distributor/IRS enable bits were changed */
  1291				preempt_disable();
  1292				switch (vcpu->kvm->arch.vgic.vgic_model) {
  1293				case KVM_DEV_TYPE_ARM_VGIC_V3:
  1294					vgic_v4_put(vcpu);
  1295					vgic_v4_load(vcpu);
  1296					break;
  1297				case KVM_DEV_TYPE_ARM_VGIC_V5:
  1298					vgic_v5_put(vcpu);
  1299					vgic_v5_load(vcpu);
  1300					break;
  1301				default:
> 1302				}
  1303				preempt_enable();
  1304			}
  1305	
  1306			if (kvm_check_request(KVM_REQ_RELOAD_PMU, vcpu))
  1307				kvm_vcpu_reload_pmu(vcpu);
  1308	
  1309			if (kvm_check_request(KVM_REQ_RESYNC_PMU_EL0, vcpu))
  1310				kvm_vcpu_pmu_restore_guest(vcpu);
  1311	
  1312			if (kvm_check_request(KVM_REQ_SUSPEND, vcpu))
  1313				return kvm_vcpu_suspend(vcpu);
  1314	
  1315			if (kvm_dirty_ring_check_request(vcpu))
  1316				return 0;
  1317	
  1318			check_nested_vcpu_requests(vcpu);
  1319		}
  1320	
  1321		return 1;
  1322	}
  1323	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

