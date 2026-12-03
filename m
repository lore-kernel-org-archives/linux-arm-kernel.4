Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5181E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y342kCUQ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LhM59tmC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EFAlqPd4MqPtbWe6zI7zXBtWP0ry9nGMFlCogK0OLyE=; b=y342kCUQfExnxo
	82cUOWl4i59fVpZsiwZqLcvl3Oycp+Uu3q0yC57Kg0pcBK4X3TMIWVEwozMU7AKJSJ+2nYRJosity
	FbxookHFAyMdE2+GwOoabln/pxb0/K2P3BtMH4qRDC+CFB4C4Ur4QLzqOlu4YhmLyNEooewQip3pK
	vIwEHDwsSfypnXrLWYu6oqocFzz3x3UrnoMwYdbNbHTEiB4Ak4LETPFg9WQntI9an5Tuyz1udvd60
	FMvu5fg4U2a53Ag0Sc7zQ5ty2kZOWB3KmVONovQ2JkBJgeYyJ54D3YC25/D8330Rx00OuaxAQAtrS
	+u6U/f189jBMeaHNqV3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC7b-0000000Fh4e-0ydl;
	Thu, 03 Dec 2026 19:05:35 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZC7V-0000000Fh1w-1Skz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:05:31 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F159014BF;
	Thu,  3 Dec 2026 11:05:25 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 1ECC03F632;
	Thu,  3 Dec 2026 11:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796324728; bh=kiTWs4Ww5oSpkzSNvqGwTtpCLdejuQoK7WFic7egFSE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=LhM59tmCjFePML/sjU3LxqYhZgGba/di0Mnuldk9c3HtoR0QeoIAl207QsDG5ph8j
	 nX/HjNRjcOjIz1gjQFmdKXNCcXYnxq9u/OgvIJN/SiGBpxQXceUf9NmcYomSsraduZ
	 CxZZpwSwsfD1dPwAyuYrg219Q81GksqsZTxVqPxY=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	sudeep.holla@arm.com,
	maz@kernel.org,
	steven.price@arm.com,
	aneesh.kumar@kernel.org,
	gshan@redhat.com,
	jonathan.cameron@oss.qualcomm.com,
	kvmarm@lists.linux.dev,
	oupton@kernel.org,
	linux-coco@lists.linux.dev,
	alpergun@google.com,
	sdonthineni@nvidia.com,
	lpieralisi@kernel.org,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [PATCH 1/1] firmware: arm_rmm: Delay RMM activation
Date: Thu,  3 Dec 2026 19:05:00 +0000
Message-ID: <20261203190500.429721-2-suzuki.poulose@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203190500.429721-1-suzuki.poulose@arm.com>
References: <20261203190500.429721-1-suzuki.poulose@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_110529_473266_B880EBF1 
X-CRM114-Status: GOOD (  14.67  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Right now, we configure and activate the RMM at boot. This is not ideal
if there are no users for it (e.g, KVM is not enabled in CCA mode with
kvm-arm.mode=rmm). This disables useful features, like kexec reboot and
hibernation. Delay the RMM activation and leave it to a user (KVM or
PCI TSM which may use RMM as the TSM for IDE setup). Use an rmm_mutex
to serialize the activation requests.

Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>
---
 drivers/firmware/arm_rmm/rmi.c | 68 ++++++++++++++++++++++++++--------
 include/linux/arm-rmi-cmds.h   |  1 +
 2 files changed, 54 insertions(+), 15 deletions(-)

diff --git a/drivers/firmware/arm_rmm/rmi.c b/drivers/firmware/arm_rmm/rmi.c
index 77255a90e0a6..8e53d4ff9ade 100644
--- a/drivers/firmware/arm_rmm/rmi.c
+++ b/drivers/firmware/arm_rmm/rmi.c
@@ -15,9 +15,12 @@
 
 /* RMM v2.0 defines RmiFeatureRegister0 to RmiFeatureRegister4. */
 static unsigned long rmi_feat_reg_cache[5] __ro_after_init;
+static bool rmm_ready_for_activation;
 static bool arm64_rmm_active;
 static bool arm64_rmi_is_available;
 
+static DEFINE_MUTEX(rmm_mutex);
+
 /* is_rmm_active: Returns if the RMM is ACTIVE */
 bool is_rmm_active(void)
 {
@@ -804,7 +807,7 @@ static int rmi_rmm_config_set(unsigned long cfg_ptr)
 	return regs.a0;
 }
 
-static int rmi_configure(void)
+static int __init rmi_configure(void)
 {
 	unsigned long granule_feature;
 	unsigned long granule_size;
@@ -1081,23 +1084,10 @@ static int rmi_init_memory(void)
 	return register_memory_notifier(&rmi_memory_nb);
 }
 
-static int __init arm64_init_rmi(void)
+static int rmm_do_activate(void)
 {
 	int ret;
 
-	/* If we can't agree on the RMI ABI version, don't proceed further */
-	ret = rmi_check_version();
-	if (ret)
-		return ret;
-
-	ret = rmi_read_features();
-	if (ret)
-		return ret;
-
-	ret = rmi_configure();
-	if (ret)
-		return ret;
-
 	/* Activate the RMM */
 	struct rmi_sro_state *sro __free(kfree) = kmalloc_obj(*sro);
 	if (!sro)
@@ -1123,6 +1113,54 @@ static int __init arm64_init_rmi(void)
 	/* Mark the RMM is usable */
 	WRITE_ONCE(arm64_rmi_is_available, true);
 	pr_info("RMI configured\n");
+	return 0;
+}
+
+
+/*
+ * rmm_activate - Activate the RMM if it is usable.
+ *
+ * Returns 0 on success. i.e., when the RMM has been activated (or is already
+ * ACTIVE).
+ */
+int rmm_activate(void)
+{
+	int ret;
+
+	guard(mutex)(&rmm_mutex);
+
+	if (!READ_ONCE(rmm_ready_for_activation))
+		return -ENXIO;
+	if (READ_ONCE(arm64_rmi_is_available))
+		return 0;
+	if (READ_ONCE(arm64_rmm_active))
+		return -ENXIO;
+	ret = rmm_do_activate();
+	if (ret)
+		rmm_ready_for_activation = false;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(rmm_activate);
+
+static int __init arm64_init_rmi(void)
+{
+	int ret;
+
+	guard(mutex)(&rmm_mutex);
+	/* If we can't agree on the RMI ABI version, don't proceed further */
+	ret = rmi_check_version();
+	if (ret)
+		return ret;
+
+	ret = rmi_read_features();
+	if (ret)
+		return ret;
+
+	ret = rmi_configure();
+	if (ret)
+		return ret;
+
+	rmm_ready_for_activation = true;
 
 	return 0;
 }
diff --git a/include/linux/arm-rmi-cmds.h b/include/linux/arm-rmi-cmds.h
index a84e50ac851c..1aa3a293af11 100644
--- a/include/linux/arm-rmi-cmds.h
+++ b/include/linux/arm-rmi-cmds.h
@@ -65,6 +65,7 @@ static __always_inline void rmi_smccc_invoke_once(struct arm_smccc_1_2_regs *reg
 	arm_smccc_1_2_smc(regs, regs);
 }
 
+int rmm_activate(void);
 unsigned long rmi_feat_reg(unsigned int index);
 
 int rmi_delegate_range(phys_addr_t phys, unsigned long size,
-- 
2.43.0


