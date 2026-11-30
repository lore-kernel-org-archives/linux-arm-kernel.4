Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58C2606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 16:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wd7s6iZw;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JukpMinI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=; b=Wd7s6iZwBjFFxc
	s5kzVRS2Gb+cuKJgqOB53Ida/3voUEA0B1D6ZK4B2LWwZSqvtobDpDqztsd/3mtXUndpeoLKG++mj
	iN5+hFQsAKhRPnLy1bOGBlxP9RW06bzj6D2Pohok/F9y6/YElVkp6jq9u8DSgm12GmI0rcwdWmRVj
	CjQckq6lhyqNMz/V3QZ0k5FspuK7ajnHDwVI2zT+a6517zct9MM11zKiEgWPxVnu0iPueqALeVzVg
	ME0eGTr88lONKPA/jRKYYvtOqfhIjPGhBuXhQEYIT1SY5BZ+TeYFV42vO5ioghpQySfKr6MylIYWy
	Dr7laCDjRDua0xa6oYeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47r-00000005FLu-0TRJ;
	Mon, 30 Nov 2026 16:21:11 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY47e-00000005FII-3rM2
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:21:00 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so9184584f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 08:20:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796055657; x=1796660457; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=JukpMinIaqBiePp7rk0wP5UB2j6ZffmRbhfB/M5c2Y5hUoBESjnb8AsBe0sPeCLgoU
         wfBrr2GgLZQND6z1hMVPexsHTXz+bpR1ZGb/K96BThMlKDU2gfu5gcLhq33h4JhBQYR5
         782JKqQjqiEvfq5LbIPNqw1LtFcHBmSBJToaz5xNZqHHqcwARlmP8vtTym43taksai4b
         5DXJShWKaVNQ6YZ26pD7EP73xmKuzc9jcnku2Dzux3rKWB8ojAXNAD5THGGSVLuglopA
         01rfjSXxfgN2yNkvvynNDlMjVPMWmQockK3rNW8wwDCyk6fxTK+g2MbUE6h1ERK8F/op
         QS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055657; x=1796660457;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GZN4efoZNUKxrQbL64JMb9xXM64zj5BjTJS02W6IzIg=;
        b=cbwMJtdE5pP9aelOAiXOfSXaiuAw7pVtSDnw63qGRFbjDohpbb2Jqde/BNDUV/jqmx
         soFIsaYIp4BAmzhn+XeaOzKpYf9WZOACSxMeNdn46PL1K7tnyPejDnG1EtS02ZHNd2WT
         BfM94OwGQO6dIATc6oJaGoElBVduVhaqIZ0/RPHUN+fpFgD40PI2PkFF8kxh1OTLbNVF
         DS+M/jEoNCiMfsMKmuI6UJJSKJjMjAYUMu8dtq8zOKo3K09nrAikctcaJU6DXnpAdpEl
         Mky/Mg7YhvxKxeqk3tfg8p11MtsaOkmmWZObBhaj9Yj2yEl1E+dFJZLcZUWwXX2FGvgq
         0o5Q==
X-Gm-Message-State: APuU4Z8ZmNLBUHYy8ae4NyO5xLDcqyX1I2mDUBC91fBSJbf6cLrVIswF
	6ikJKImPZEJE7CmbxFdmSN89BKvE664bG3pnjuoo47ZqiQOekQd9zLCUk8eUcr2pr58=
X-Gm-Gg: AZFdTZfKgo43tkwbYilmQP0m/7WWMGjAUfgHrglRUoJc/MoW5a7ulNhSFs0gMHfQS0r
	pRdxDh42k3MVCn2bUA9dypsl2/60vo3onAJfhJVBr6B2pP22KTx8LR7l3R0HNJgHeZzd9Y9Xq5V
	2/MRxXKMmKxMhKN8+5ogcwIB8VzeKpSsUDD2VrjYpgeN7IpfcjeD8WekPI/Gz9wwWsTjgL6o+ae
	sbs+zaJaLkNf1uqKSNvQAvBCNA9tAn20Ka42M59XmoJJO/f/vnve4FFuQEVfISvbvVTKgZ3fmok
	DU3X0zMzs5uBPLNkvvHX2QjvH6yJqDeY+Bu4ydbZJFCpizUD9TpuRE4Vw5LOuZt6iRpiUdXwRfL
	g8mxdDNnVrp0+OUjWI+qp1paZ+Q+6d/OTrc2FqzLwtGdE2hfsuSdqi2aNuR/g2VbYI9Rw1Norzb
	2vPe3vV/AM8gLBecQO5E6fphNBV38SwBXadcAFSrwefCL+jP90fyti06dMKMQuO+mI8JKVVt4ML
	f+7uq70gNRKZ6dJi4Zfz2SSbjO1mMbFnsxsNfQT/Z0ZMhQeJffSfoX6p194bjX84XLTIldU4J+h
	3OKaHPJy+a3zIUR+cBdqdJbM4guwtrXEPg==
X-Received: by 2002:a05:6000:2082:b0:4aa:ba0f:c24 with SMTP id ffacd0b85a97d-4abb3956754mr66990935f8f.40.1796055656880;
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
Received: from pop-os.local ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm66295253f8f.48.2026.11.30.08.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:20:56 -0800 (PST)
From: James Clark <james.clark@linaro.org>
Date: Mon, 30 Nov 2026 16:18:25 +0000
Subject: [PATCH v2 2/3] perf: arm_spe: Factor HW discard mode out of
 arm_spe_perf_aux_output_begin()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-james-spe-software-discard-v2-2-0d30ead79c6d@linaro.org>
References: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
In-Reply-To: <20261130-james-spe-software-discard-v2-0-0d30ead79c6d@linaro.org>
To: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Leo Yan <leo.yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, 
 Al Grant <Al.Grant@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Clark <james.clark@linaro.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082058_983865_34E91768 
X-CRM114-Status: GOOD (  17.45  )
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

Discard mode doesn't call perf_aux_output_begin() or emit aux records,
and enabling it never fails. We'll add a second discard mode in the
next commit so it will be cleaner if there is a separate begin function
just for discard mode.

No functional changes intended.

Signed-off-by: James Clark <james.clark@linaro.org>
---
 drivers/perf/arm_spe_pmu.c | 33 +++++++++++++++++++++++++--------
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 159cd02bc69f..0f2ef6308b94 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -363,6 +363,11 @@ static const struct attribute_group *arm_spe_pmu_attr_groups[] = {
 	NULL,
 };
 
+static bool arm_spe_discard_mode(struct perf_event *event)
+{
+	return ATTR_CFG_GET_FLD(&event->attr, discard);
+}
+
 /* Convert between user ABI and register values */
 static u64 arm_spe_event_to_pmscr(struct perf_event *event)
 {
@@ -609,17 +614,25 @@ static u64 arm_spe_pmu_next_off(struct perf_output_handle *handle)
 	return limit;
 }
 
+static void arm_spe_pmu_begin_discard(struct perf_output_handle *handle,
+				      struct perf_event *event)
+{
+	u64 limit;
+
+	WARN(!arm_spe_discard_mode(event), "Expected discard mode");
+	limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
+	limit |= PMBLIMITR_EL1_E;
+
+	write_sysreg_s(limit, SYS_PMBLIMITR_EL1);
+}
+
 static int arm_spe_perf_aux_output_begin(struct perf_output_handle *handle,
 					 struct perf_event *event)
 {
 	u64 base, limit;
 	struct arm_spe_pmu_buf *buf;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard)) {
-		limit = FIELD_PREP(PMBLIMITR_EL1_FM, PMBLIMITR_EL1_FM_DISCARD);
-		limit |= PMBLIMITR_EL1_E;
-		goto out_write_limit;
-	}
+	WARN(arm_spe_discard_mode(event), "Unexpected discard mode");
 
 	/* Start a new aux session */
 	buf = perf_aux_output_begin(handle, event);
@@ -782,7 +795,9 @@ static irqreturn_t arm_spe_pmu_irq_handler(int irq, void *dev)
 		 * when we get to it.
 		 */
 		if (!(handle->aux_flags & PERF_AUX_FLAG_TRUNCATED)) {
-			if (arm_spe_perf_aux_output_begin(handle, event)) {
+			if (arm_spe_discard_mode(event)) {
+				arm_spe_pmu_begin_discard(handle, event);
+			} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 				arm_spe_pmu_stop(event, PERF_EF_UPDATE);
 				break;
 			}
@@ -864,7 +879,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	    !(spe_pmu->features & SPE_PMU_FEAT_EFT))
 		return -EOPNOTSUPP;
 
-	if (ATTR_CFG_GET_FLD(&event->attr, discard) &&
+	if (arm_spe_discard_mode(event) &&
 	    !(spe_pmu->features & SPE_PMU_FEAT_DISCARD))
 		return -EOPNOTSUPP;
 
@@ -884,7 +899,9 @@ static void arm_spe_pmu_start(struct perf_event *event, int flags)
 	struct perf_output_handle *handle = this_cpu_ptr(spe_pmu->handle);
 
 	hwc->state = 0;
-	if (arm_spe_perf_aux_output_begin(handle, event)) {
+	if (arm_spe_discard_mode(event)) {
+		arm_spe_pmu_begin_discard(handle, event);
+	} else if (arm_spe_perf_aux_output_begin(handle, event)) {
 		arm_spe_pmu_stop(event, 0);
 		return;
 	}

-- 
2.43.0


