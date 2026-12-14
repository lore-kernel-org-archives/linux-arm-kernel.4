Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C83B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D4i98ota;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=E193VtG4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YcGLDuP/OVcCiKqIMJqN8CgESYDR5uZRqJIJtC4nmcA=; b=D4i98otaH/VzV/
	ZK7b7ZpqDxjJ595q1Yb9irnK/s4CPXC6N3gnyLPhl8wGSyoxbaE00a8Ii8UdG/5bTelC0UAPLUH7H
	2hozcgsEReY5SZCNJ4k6hXkX286Zs2Nw0/qUV/R4l1zJMSW64eHetCcvD0HG6LWkAV+r51FgRZzEQ
	cJer99urkgF4W1aDBIN6cSfONrkMbwpOqya6RJP/ppUD4YTmVqHVA3R7cTGcNZvX+SlmbiEfwvRA9
	zaVziq+7ljltpM0uGvckjWMgWDrQ0uZGFgIV0q+A6A39st+zDXvJ1n3XhqEAmqU6UUWU0meF/rIUx
	WYs+sbDRL297aPAzlEzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQE-0000000992J-2CJP;
	Mon, 14 Dec 2026 23:25:34 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQB-0000000990Y-20HF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:25:33 +0000
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 4BF0C20B716C;
	Mon, 14 Dec 2026 15:25:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4BF0C20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290724;
	bh=YcGLDuP/OVcCiKqIMJqN8CgESYDR5uZRqJIJtC4nmcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=E193VtG4IwJKU5CVfTIi0samYDlOepB0j/H6kGGZ30KFH3mVSsGCbRRjst9634yWO
	 AS9u4VBt/l5zUMrBQowk5TSPjHZd4mu0Aor0L6PDiRTKG2lgmagPEB6OCYCYLhJLav
	 G92Mt68sNacKhnI7u9Syff+M439PDRn/7tT1HvfE=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:25:18 +0000
Subject: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Kameron Carr <kameroncarr@linux.microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290727; l=2876;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=aR+OwHsGU9jBHJLnvFMUjSDYzb6bHpBZ4CmX70mUqxg=;
 b=qWqaOn3SQLDfVUqrpJStUmiwnZ2ao7nGF70MSMjFgcdR4XrlIM9uqQapMGvdqnXLP4OKvnJTs
 eZUdmQY4opzADbdfQotHJQ2xvn4WFNq1KOs2fAendNbJiADco+Y8ZTN
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_152532_246107_5115CC11 
X-CRM114-Status: GOOD (  14.20  )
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

Consolidate all Hyper-V RSI hypercalls through a single helper function.
This will allow the next patch to add timeout handling logic in a single
place.

No functional change intended.

Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>
---
 arch/arm64/hyperv/hv_core.c | 42 +++++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
index 2f6fc14..b8eff75 100644
--- a/arch/arm64/hyperv/hv_core.c
+++ b/arch/arm64/hyperv/hv_core.c
@@ -19,6 +19,28 @@
 #include <hyperv/hvhdk.h>
 #include <asm/mshyperv.h>
 
+/*
+ * hv_rsi_host_call - Invoke a hypercall from a Realm using
+ * RSI_HOST_CALL
+ *
+ * @hostcall: This CPU's entry in hv_hostcall_array, holding the
+ * hypercall registers. Updated with the registers returned by Hyper-V.
+ *
+ * Must be called with interrupts disabled, so that @hostcall cannot be
+ * reused by an interrupt handler on this CPU.
+ *
+ * Return: the hypercall status
+ */
+static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
+{
+	lockdep_assert_irqs_disabled();
+
+	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
+		return HV_STATUS_INVALID_HYPERCALL_INPUT;
+
+	return hostcall->gprs[0];
+}
+
 /*
  * hv_do_rsi_hypercall - Helper function to invoke a hypercall from a
  * Realm world using the RSI interface.
@@ -40,10 +62,7 @@ static u64 hv_do_rsi_hypercall(u64 control, u64 input1, u64 input2)
 	hostcall->gprs[2] = input1;
 	hostcall->gprs[3] = input2;
 
-	if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
-		ret = hostcall->gprs[0];
-	else
-		ret = HV_STATUS_INVALID_HYPERCALL_INPUT;
+	ret = hv_rsi_host_call(hostcall);
 
 	local_irq_restore(flags);
 	return ret;
@@ -134,10 +153,7 @@ void hv_set_vpreg(u32 msr, u64 value)
 		hostcall->gprs[4] = msr;
 		hostcall->gprs[6] = value;
 
-		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
-			status = hostcall->gprs[0];
-		else
-			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
+		status = hv_rsi_host_call(hostcall);
 		local_irq_restore(flags);
 	} else {
 		arm_smccc_1_1_hvc(HV_FUNC_ID,
@@ -186,13 +202,9 @@ void hv_get_vpreg_128(u32 msr, struct hv_get_vp_registers_output *result)
 		hostcall->gprs[3] = HV_VP_INDEX_SELF;
 		hostcall->gprs[4] = msr;
 
-		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS) {
-			status = hostcall->gprs[0];
-			result->as64.low = hostcall->gprs[6];
-			result->as64.high = hostcall->gprs[7];
-		} else {
-			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
-		}
+		status = hv_rsi_host_call(hostcall);
+		result->as64.low = hostcall->gprs[6];
+		result->as64.high = hostcall->gprs[7];
 		local_irq_restore(flags);
 	} else {
 		args.a0 = HV_FUNC_ID;

-- 
2.45.4


