Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D70B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kvc+jVLa;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NVLziy8j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=; b=Kvc+jVLafE6W//
	Dy8DDm/iIVRehriHOFsw9iO71Sn0r1nLZ+RUBxwTXbg0EP3ZRYRH1aKtxmE3QAPxn0r1/y0S8oAsT
	RStdFrr1TDGyoHK1KBy/toLkLRa40ZIOxN9x5h3CnubdMhLo9OPMdcmBlBC+iw1K0+spdusXQRJfE
	awwI8SwZF9717WD0BOI+5Sss/u2KoNwadzbQA323t0zfgFTVc4ZZtE+ND0cZwE+ffV7czDOnKcQMq
	erbybNQVaQ7+cou1KTV8e4VPCh4s2akO9MkWykF0+HFgTyPDNz0Al3SpyGFmo2KXCPb1qIqZCPkvi
	3S4KB8ZsD0Robt+/GrmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47r-00000005FLh-06JG;
	Mon, 30 Nov 2026 16:21:11 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47d-00000005FI1-3xWo
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:21:00 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48e3b22e971so5536875f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055656; x=1796660456; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=;
        b=NVLziy8jkEHVqnFoEoYlUwtCucC3rqYs4kO+u876nE3pzZsfuo50Nl0gTo8sfFz2Uf
         kgeHxZkhCv8D+V2C/SsehxJuMIZ7JWoOzcXyMLmpF3JH74E+a/0N3xEwflbtNsO7fd7d
         yS7oMqIG3yOAwK8ZRqjpK+FWaMDSw6sVHZ6vWojnDMgU/wk8/1jNqyIlM+R/Ech7Mq4q
         wm24FWAkWG7LknpUBoIfA4bK3TeEVeBKug75lmtWqKcKHhBE6N146lRVsYebXRcmHdqc
         VkwXIYS1WgkMBNSW0oCxi+0FCRHNtTblKClmZ4gW9NIZ76023vmJOENNT6t7XrMzcKkS
         n4Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055656; x=1796660456;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KInWaPgj74VGIlCu6ParKJ+Mt3mlrhJ4kX/aXhu5OKo=;
        b=TNBOjwvcLYlkRj15yt66giRBaE9iRqe0GIROgGnf/71WiCLSbey2S7SI/vYm5KHytT
         Lw+Pil87+mjQ0CM18Eagk+ERxJHTzNqtkJj4TDPuGIA/OlZOWHwpvki0NcQ1Vty5a4pE
         EuKRYBlj3c843C9Kdk/Olv0Bs7SrW72GmNq110tvpqnEpirAmYXQp82/HCHEkKGc3SGT
         gTXsLY9ArF/1g6Skin+RPYJz7lv1TILnRdA+GjVibGI4CCLjlhq5uqNYR+AZrXEAxaCm
         lnVMmtHoG2f1TeXb1K38PrTN+sm4PxvBNJT8T0SRFKhrNCU1QkwiXh9E6CjodNdh4Dfj
         V3gg==
X-Gm-Message-State: APuU4Z/MPBh0FK2ATRibunm0+iTPkSOZOF4pLZvhIcsUTYTbvk6djXad
	uUA2fB7lJz3aPy9kHd+9dpeDy++SVSvJ6snfA1h7LbeU73RhtiGgjDpbyohiFsDVwSY=
X-Gm-Gg: AZFdTZeWlMkA4TWpHx9KN9zv3/VWEUpjXqeCT/0VdgQzJyEmKffQyFbqnNWOk4cMY7j
	kzWc7KHviM+tkYKbMhQZo3M5FK5GvABpu+jH41saKn9z/poOgof9L4BpgDpCPfQocaLjTkSab+O
	s9eSrPryWUW+B4HV0K94xlgrbkPRrazbWhi67YZYkHiMrYi/u4PPCaHDBc/9GM2lmC19cgPj30t
	MTbXChcW6cJIsjg+G1bN7zZhmemfB8TkjTsXDl+NRcsDoVhS/AkvrAEzZXWiz71jc4+AedQGLci
	fHHezn31odPq5aqG71g7ePelRy3sO6i6cgcv/vaF51/GO1WcEnXgZ53sdZg4MlRpCB9+I62Umwr
	i1oMVxmHkXc9boT7RTbblMhb9QnCXcVAD0pwlkPNRe11mI9fLpwxycIXbX277ymFTTQXKxhfw1H
	N7+CuUlUp8uIMvzBYVQojyrOkuAuPEed8nAnhyi5YftX12HyQJKxvnIOxTLrD9QnxeQ1f19PWCx
	B0mnRCleC8ooFMgyCExVqHfD/qBpYQSgg5dY3AEdFGBhRZSdr4//d7GMI0sQJK9lIsl2eyxvGio
	A82G56qKnCetl8/pUUNxyLTigJ9fWvI0
X-Received: by 2002:a05:6000:25ca:b0:4ac:7595:6f67 with SMTP id ffacd0b85a97d-4ac7595721cmr62241219f8f.40.1796055655913;
        Mon, 30 Nov 2026 08:20:55 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:55 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 16:18:24 +0000
Subject: [PATCH v2 1/3] perf: arm_spe: Factor aux output and flags out of
 buffer fault handler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-spe-software-discard-v2-1-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082058_012661_AE9985C7 
X-CRM114-Status: GOOD (  21.18  )
X-Spam-Score: -2.1 (--)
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

Software discard mode will still want to handle buffer faults, but
doesn't have a real aux buffer to set flags or call
perf_aux_output_end() on. Factor the aux buffer parts out of
arm_spe_pmu_buf_get_fault_act() so it only decodes the fault, which
better matches the name and can be used by the new mode later.

This makes the arm_spe_pmu_stop() handling a bit simpler because it
doesn't need to conditionally call arm_spe_perf_aux_output_end() anymore
to handle the case when the fault handler didn't do it.

No functional changes intended.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 drivers/perf/arm_spe_pmu.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..159cd02bc69f 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -677,11 +677,12 @@ static void arm_spe_pmu_disable_and_drain_local(void)
 
 /* IRQ handling */
 static enum arm_spe_pmu_buf_fault_action
-arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
+arm_spe_pmu_buf_get_fault_act(u64 *aux_flags)
 {
 	const char *err_str;
 	u64 pmbsr;
-	enum arm_spe_pmu_buf_fault_action ret;
+
+	*aux_flags = 0;
 
 	/*
 	 * Ensure new profiling data is visible to the CPU and any external
@@ -703,12 +704,11 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 	 * flag to indicate that the last record is corrupted.
 	 */
 	if (FIELD_GET(PMBSR_EL1_DL, pmbsr))
-		perf_aux_output_flag(handle, PERF_AUX_FLAG_TRUNCATED |
-					     PERF_AUX_FLAG_PARTIAL);
+		*aux_flags |= PERF_AUX_FLAG_TRUNCATED | PERF_AUX_FLAG_PARTIAL;
 
 	/* Report collisions to userspace so that it can up the period */
 	if (FIELD_GET(PMBSR_EL1_COLL, pmbsr))
-		perf_aux_output_flag(handle, PERF_AUX_FLAG_COLLISION);
+		*aux_flags |= PERF_AUX_FLAG_COLLISION;
 
 	/* We only expect buffer management events */
 	switch (FIELD_GET(PMBSR_EL1_EC, pmbsr)) {
@@ -727,8 +727,7 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 	/* Buffer management event */
 	switch (FIELD_GET(PMBSR_EL1_BUF_BSC_MASK, pmbsr)) {
 	case PMBSR_EL1_BUF_BSC_FULL:
-		ret = SPE_PMU_BUF_FAULT_ACT_OK;
-		goto out_stop;
+		return SPE_PMU_BUF_FAULT_ACT_OK;
 	default:
 		err_str = "Unknown buffer status code";
 	}
@@ -738,11 +737,7 @@ arm_spe_pmu_buf_get_fault_act(struct perf_output_handle *handle)
 			   err_str, smp_processor_id(), pmbsr,
 			   read_sysreg_s(SYS_PMBPTR_EL1),
 			   read_sysreg_s(SYS_PMBLIMITR_EL1));
-	ret = SPE_PMU_BUF_FAULT_ACT_FATAL;
-
-out_stop:
-	arm_spe_perf_aux_output_end(handle);
-	return ret;
+	return SPE_PMU_BUF_FAULT_ACT_FATAL;
 }
 
 static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
@@ -750,14 +745,18 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
 	struct perf_output_handle *handle = dev;
 	struct perf_event *event = handle->event;
 	enum arm_spe_pmu_buf_fault_action act;
+	u64 aux_flags;
 
 	if (!perf_get_aux(handle))
 		return IRQ_NONE;
 
-	act = arm_spe_pmu_buf_get_fault_act(handle);
+	act = arm_spe_pmu_buf_get_fault_act(&aux_flags);
 	if (act == SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
 		return IRQ_NONE;
 
+	perf_aux_output_flag(handle, aux_flags);
+	arm_spe_perf_aux_output_end(handle);
+
 	/*
 	 * Ensure perf callbacks have completed, which may disable the
 	 * profiling buffer in response to a TRUNCATION flag.
@@ -929,6 +928,7 @@ static void arm_spe_pmu_stop(struct perf_event *event, int flags)
 	struct arm_spe_pmu *spe_pmu = to_spe_pmu(event->pmu);
 	struct hw_perf_event *hwc = &event->hw;
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
+	u64 aux_flags;
 
 	/* If we're already stopped, then nothing to do */
 	if (hwc->state & PERF_HES_STOPPED)
@@ -946,10 +946,12 @@ static void arm_spe_pmu_stop(struct perf_event *event, int flags)
 		if (perf_get_aux(handle)) {
 			enum arm_spe_pmu_buf_fault_action act;
 
-			act = arm_spe_pmu_buf_get_fault_act(handle);
-			if (act == SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
-				arm_spe_perf_aux_output_end(handle);
-			else
+			act = arm_spe_pmu_buf_get_fault_act(&aux_flags);
+			perf_aux_output_flag(handle, aux_flags);
+			arm_spe_perf_aux_output_end(handle);
+
+			/* Assume PMBSR only needs clearing for real faults */
+			if (act != SPE_PMU_BUF_FAULT_ACT_SPURIOUS)
 				write_sysreg_s(0, SYS_PMBSR_EL1);
 		}
 

-- 
2.43.0


