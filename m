Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA648606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 23:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hmPJQ2I5;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bwbY196j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=92S4egK6H61xXHK+NEY6EFXe8YhD0cG6HnZrk0LMm/A=; b=hmPJQ2I5sMaips
	+CR/RH/yOqrs9PcJ+lUP8AZOyJ9pWmT3LroBuA5QYJhLWpf+Zk0+pDUjZAK2VaJMMk76IVCvw4tUR
	7ZXIuHGcE1ZdJO/njA5AMj2o59hSHzfdMVF+1K5ZdPz389O1H22VnHdOckSypd8gQ6BsBf8ud/5QQ
	zmn4Ac/+VMQBrXY3ZY4QaLXddRqqLMSxxYwP098ONko5bVtlTO/e6eWZMZy9pwsb+NefhQ9SUces0
	WkcQ5tqITjF4ufglSqGWZlbdym4eFRayn0BAjneLjM3mu2HIi2506O3AWIZ1A1pjr9Q+O0Wp/baHI
	6YIiqU8OQQeR4uRqpCQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQU-0000000996n-38GZ;
	Mon, 14 Dec 2026 23:25:50 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdFQC-0000000990b-11na
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 23:25:34 +0000
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7FFFD20B716D;
	Mon, 14 Dec 2026 15:25:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7FFFD20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290725;
	bh=92S4egK6H61xXHK+NEY6EFXe8YhD0cG6HnZrk0LMm/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bwbY196jkFGU961izQOwcMR7veparB5k0ySlYVLjARm43aTFrlAZQs6yu7V/L6yPE
	 m+f09HJGeNTI/Wy6aGQ9YMy+bAm4TUmm8Vmeo+L0+B3m8DYgQ+B9FGPsuGJM3sSviG
	 8rYNuus0f0sEqWFse4wMbtE08d2x/TYDrHcqWVXs=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:25:19 +0000
Subject: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290728; l=2266;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=bzOD21LmTymi23SX6ghPgNPXTQ732K8Fjj5NwUF9OXg=;
 b=YvXatQrhHMnBodLf98bBk2kTWK8joSM9t5z3nnOyvxaEjYX7IV3E/EpvHtMjTGr7P7MS34ZPc
 O3F3qa4pIHiC4863vB8xOF7x1804ueqlIeU+iVngRaLfUxew/CXoaGw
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
X-CRM114-CacheID: sfid-20261214_152532_321388_BE32314E 
X-CRM114-Status: GOOD (  13.35  )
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

Typically when a hypercall runs for too long, Hyper-V returns to the
guest without advancing the guest's program counter. The guest
re-executes the hypercall after handling any pending interrupts, and the
hypercall continues where it left off.

This is not possible in CoCo VMs, where Hyper-V cannot control the
guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
the guest must reissue the hypercall. Currently, hv_rsi_host_call()
returns the timeout to its caller as an error which could result in a
BUG_ON(), etc.

Make hv_rsi_host_call() implement the same timeout handling logic as TDX
and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
is using the CPU's rsi_host_call structure.

Suggested-by: Michael Kelley <mhklinux@outlook.com>
Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>
---
 arch/arm64/hyperv/hv_core.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
index b8eff75..f041a2f 100644
--- a/arch/arm64/hyperv/hv_core.c
+++ b/arch/arm64/hyperv/hv_core.c
@@ -29,16 +29,35 @@
  * Must be called with interrupts disabled, so that @hostcall cannot be
  * reused by an interrupt handler on this CPU.
  *
+ * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
+ * reissued.
+ *
  * Return: the hypercall status
  */
 static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
 {
+	u64 control = hostcall->gprs[1];
+	u64 status;
+
 	lockdep_assert_irqs_disabled();
 
-	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
-		return HV_STATUS_INVALID_HYPERCALL_INPUT;
+	for (;;) {
+		if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
+			return HV_STATUS_INVALID_HYPERCALL_INPUT;
 
-	return hostcall->gprs[0];
+		status = hostcall->gprs[0];
+		if (!hv_result_timeout(status))
+			return status;
+
+		if (hv_repcount(control)) {
+			control &= ~HV_HYPERCALL_REP_START_MASK;
+			control |= (u64)hv_repcomp(status) <<
+				   HV_HYPERCALL_REP_START_OFFSET;
+		}
+
+		hostcall->gprs[0] = HV_FUNC_ID;
+		hostcall->gprs[1] = control;
+	}
 }
 
 /*

-- 
2.45.4


