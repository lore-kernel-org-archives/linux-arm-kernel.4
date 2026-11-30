Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFCE606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f653wmsG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qx5p0fvt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=; b=f653wmsGnnY37r
	nGLpLJwH0ep/JWA5mLB6RZlAaV4vvPc1aQzEndV5POtuX97xQLvojpCyUVPSElfAoFj3N09qNLidC
	dm9T7bHNXqQHnng5YXz6YTffvYx3vO8RboqYJ3+U1b0G9CQsHqYJSJ1+P9wS4snIMXARv5UKiHvdF
	kyZGRs6g9PG2aqMkZRB6J1GZppVV9j1IKlTP/yROgpYWxmszI/w/b5YE0eMvIIMLO/Ebqd7xJVnKM
	dyUejpf5YOSFiqdoQyuKRwkG5vVDOt//D23JsJpbzSPHGJKPqrorec8KVgUW7ZOSPhOnEd8MQJdzb
	DoWuhcGUdkpY2iGBZWwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXue4-00000003N1f-3Eyc;
	Mon, 30 Nov 2026 06:13:48 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXudx-00000003MzP-1QDD
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:13:44 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6242978a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796019220; x=1796624020; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=Qx5p0fvtsEHUGKOfYg0p1dStxDuxKkEsGglgQH5YbwPRaurp+38J2LApO6R1KoQHw7
         dpfLmyhLO/D7lkAMoL1v0TwZHVHQcudOnM84mE2zELcwQvLa07IYgz7lHP4kKtVvQKHM
         G92h6reUcYTHi7jaHI+sbe6xXGm+4fl64HXpiGaq/p8eTxT0RRDcNTXeT0JbYxGl8FP4
         pidZvm0yhDpDFAZxalXBQp03V1fZgYBf3/5+/96Y1Nesrl9fSf7ylgsf0CGjwNt9f54J
         UMFYAJ0usNSRhl6DIXoub1dtvMGJ2f7O94iYMSbnZrriJf3C+NFEDaYK7zB+CVBEy0Hj
         7IWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796019220; x=1796624020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsm/Jiu0mJAjcsxImOCE1OUUGzn/bJctn4Yvzo9Pzs0=;
        b=QqCJaeqH77fLB32h/KP/RCtg5HSmWZPNVDSfgpkyIsI1jmWR2Yx+uw5ceJTMF7eSd4
         Mrwvba/1TdzDb362x0aXTp6TJmRZnxp6KlYAciWEfeCTtN2UarDE9DqEi/dBSLwIP/B5
         EFYDF0KcYLxkBlbSkr8zzaV7O44fyFKw4HmQJNGRjuOdpEW/CHuN0vxQ6cpCUyhyoeIp
         C2DqOAD+E7n8HY+qQ3EXxTAJyjAfvJYd8wqD/EDn0ti38JPMrnvuUz5MGukh+if57/mr
         9Itw8yUsEX7SW6/HDIfCLNobxnQVPITklCdjBL4O99Sw2pbjnmtP8QS0F9fGqQDxXTs5
         YP8Q==
X-Forwarded-Encrypted: i=1; AL+hErEztNbeIHDVkYZiTrS48hinY1oUIZFPeAP1jrK3+tJMQhZx+jN3U3cuDgf2T2SIPNUylAwFksNYEPx8ZU4iwxuq@lists.infradead.org
X-Gm-Message-State: APuU4Z9Ju3MY39Z4gYT8ig30pga48lIESqmuci0tKKhAFWcTtfet5a2L
	HWEzuu46IKMy3U+hfoK6WljrHdlz7yGX3wIDQc+w2ad355PNQqqBuFTY
X-Gm-Gg: AZFdTZcxTUFWPB84JIiGEOr/yoFGRk0vmwDrpgRFoeaZ6spL1OGUEpmL3JG+GyA8zbP
	YpYATJX7rGlvatNNNbwDYcYXZ9DzIPJD1RhYGF1i/lHGd5FDSfWFHxCu5WpDFvbHeT42ue0FCNs
	LgSGBIe4c3KSNewMilpJ2jgknfAKIP44210fChg3fsC9o5dKm9DhOL7XUuP3w8zxGOvRZzlPUSq
	o7/ZSeY+ntewqCzNqBJ2K/ipmgZIuu/8x32fSugWKVXQYpGE5oC2PYIUs6XlbXw2WFxfmOE+kWi
	XaAgtki1vsCiiryn/gRpMU8EJv4yL4wpRxXJKsIMCx6xvgX0i/DgEJuW3mTZLhmKqiVwPDKz/Jg
	NtgAat6aKy0FVAaliJJLASEaTHdY9TPdSNRwEePcZ1RtCbTErXaaBhQMC6DnyGPCmWqyCqCEtCV
	zqdHik0Mcll8fugTeluwHa0uiGN1aAWNE1aHM6ASjLK8nXX2Tg5bEbM5FghK4Pvc5BN9UCON266
	55RiKAAgV5brA9BdGa/pOTet/KwyDednB400QREQY2teepM34tvngq7qLxd3FDiiV8dOpk/OKpn
	Z/LDlph7pXZPuk1el36mtpDZFhN7zwszfA==
X-Received: by 2002:a17:90b:50:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b41c7b6044mr32993716a91.2.1796019220271;
        Sun, 29 Nov 2026 22:13:40 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b704cfesm19935389a91.1.2026.11.29.22.13.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:13:39 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: will@kernel.org,
	mark.rutland@arm.com
Cc: robh@kernel.org,
	leo.yan@arm.com,
	james.clark@linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ping Li <leeonion.muyu@gmail.com>
Subject: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter against PMSNEVFR_EL1
Date: Mon, 30 Nov 2026 14:13:30 +0800
Message-Id: <20261130061331.90095-2-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130061331.90095-1-leeonion.muyu@gmail.com>
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_221341_402563_0E4EA709 
X-CRM114-Status: GOOD (  16.60  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

config3 is validated against the mask probed from PMSEVFR_EL1, even
though it is written verbatim to PMSNEVFR_EL1. Implementations are
expected to use the same bit positions for the two registers, but the
borrowed mask also lets an invalid config pass the early check when
FEAT_INV_FILT_EVT is absent, deferring the error to the later
PMSFCR_EL1.FnE feature check.

Probe the supported filter bits of PMSNEVFR_EL1 separately and
validate config3 against its own mask. Keep a full mask when the
feature is not implemented so that any attempt to use the inverse
event filter is rejected at the earliest opportunity.

Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")
Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/perf/arm_spe_pmu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
index 707778c67dab..0b1a088bb7c7 100644
--- a/drivers/perf/arm_spe_pmu.c
+++ b/drivers/perf/arm_spe_pmu.c
@@ -92,6 +92,7 @@ struct arm_spe_pmu {
 	u64					features;
 
 	u64					pmsevfr_res0;
+	u64					pmsnevfr_res0;
 	u16					max_record_sz;
 	u16					align;
 	struct perf_output_handle __percpu	*handle;
@@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
 	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
 		return -EOPNOTSUPP;
 
-	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
+	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
 		return -EOPNOTSUPP;
 
 	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
@@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
 	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
 	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
 
+	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
+		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
+		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
+	} else {
+		spe_pmu->pmsnevfr_res0 = U64_MAX;
+	}
+
 	dev_info(dev,
 		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
 		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),
-- 
2.34.1


