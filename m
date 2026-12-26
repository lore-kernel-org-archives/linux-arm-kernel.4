Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED96A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RAObitrn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVDrfPwV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=; b=RAObitrn38+Lx0
	7lUy8SQvyVrROq/Pva1tTxkuJmeKrDIOdsJor80n0RHt+CTWDJQOyW/9RGtAFVS1sY1lNeMNpuvwb
	2M4OQBCgazqeADPU3lsecFnhDyWWBhxFN3zZUkCMcd1qb6qOEqxunYrAtNlHiN9o8FLehC9hGTF5f
	X3g35vvZG927yGyjNsSoWhXgAnwts1Suh5OOztSPuoezAPXeCJpuD8C16wu3duv+fLnYMDWhXx1ZA
	nxbioy1s7XuMqiBm3/Uf+oC2jJaK/nKTO3L2bgxM+uG9WouzxEeu/Q1oBAXu3vmHSa2hZ0BmONtT7
	nFIC68kGxu+uUCjLAuaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVym-000000003cY-34Xm;
	Sat, 26 Dec 2026 17:54:52 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhVyd-000000003Zt-3XKp
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 17:54:44 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2749118eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798307683; x=1798912483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=ZVDrfPwVZYs8kOn6pmMQi6HyFpyuoqUBqUS5ZXwCn0YlyEbPQbp2bQ7ASN6zDp27rG
         dJyiSGPLnPDxcivXRKW76BzJftyycwkfdPgCBsomKYFj8voPe/y8oXPXAovjpRWpRYG5
         Sig5EaZE3+rjdechpDT0YE6/XAuV/dBF7bDkvsAggBodvOX8ts0pPX32myBzvxplDiIp
         Fqaxos1JB/bOc4OYlgQIN/8AtS+Y0ChfbbAbZIxlZTbVfFXRibXkgMVHd599Skt9TTgk
         HIOzCdvdxsjTrPgqSU5wMqDAJzow3wu+i9KkPp8+dNlGXFdH+XZLmzT0clfQ1XHHuavx
         McSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307683; x=1798912483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NkViYoew7X3VJSkf9gqjbj4Wrtro11JuMk3vRlTq9Ec=;
        b=owp5T12xkbXEmrnkW286Rz+5ysnUPOMRN2oRHOQuXICdhCYfIBmzw8l1sXPqkzL6Ke
         IDmsFE2Si8cBFtgPMyeSsy2zFYo2j67XW7otXTcqVmmkhTMQJdPwr4EmTf2Y1jJ5v4Z/
         +VE7QOeVUgNjqnkfBYCz+Bwrd076yTZhYdOOHyhGD29nhUnZ+PFFQKc/T8zmVu70u+rT
         SZHORpUI/Cs8AxfFgFHszjrA6JBU7TS8371lTBgnZ9wcxtBDN5jIVAs+PHDiMqCzIZGb
         1PrFqWUUlPo2wW3yR5XxTkT1Dh7kGidZ2U52PSmoRGfeuuEDKO5yiAcDibMMwknGyRtV
         DYiQ==
X-Forwarded-Encrypted: i=1; AL+hErFE5vQnchTRZLLRxlrd0nZXryMT8SFPm8q04NI/fdK3+Dn9LB44M3kWNl56wnmd2L21ktmCQQmqHt2fgEqN/+pd@lists.infradead.org
X-Gm-Message-State: AB4q+uEGXeyfst32UWPA09FD4tlAELVyLdjBT9NsgXWaukCAmVBv9WEo
	iNTVvIZS+A54yQZ8o3lsoHgJaJV3TRixdZJEq0suY3wBUBfQSOXLXFCJ
X-Gm-Gg: AZFdTZdJS3/2qd5lfP7EvlmqwDW2kdr4BleA0JtUzJc5cqwzFpBBCu591MgdTi8FR66
	LtGeMKGtjJs4LXdc5hAlUzPkZwbJ45OfPCsoCL+KtPAlLzLLDTy4pKfIAPy2wEIfa0sj+R/59DF
	W1SV6bY9JcNyRln5Y04hQujKm8uNV1LIc7cPNhrocJisZd79LukMw+Nn6aIcY4GQxEGobGfoOzs
	j22mp/4Kdz+MLDdSPBY9LiLHrgapLVCwjk4tkwMbVY1jRrzq8NikR+sHYIVyB/egpYT6FQWEIDK
	Et6o/VdXCpPpuLoL0d2jqXwwD6NP4/HrSd5DFXV+zPWwcGVQ5fbtygT3kYd7sKmi+BOiXemvbCw
	N6Fn/zLVAFHibNMJDcmidsSH7PEY/2HtDbj48Jms0kWqeiyPBylKv+sMeNsb9JqBHI5pxt2gguN
	5X6CqEJsDoAa8dakCt4fUl6JChEQ7HtEGvIw5Gp6EkoN1KUjDwpdnNx4TC2fS5mPvg25Xttvq9M
	8wa7rLWQXB2QbKxioEuA37+5Oc2vLYG1yhG5+gz33RZZeFI+15Q6PAxDmSDRW0/1HirIjdQvFY1
	BwlyiYaFWOTdurV4TaTqh+ryYoxh5iIRhKNIIuZ7q/TjBk/I3kY/k9KoXKcOfim8qREKom5vYbW
	RJidCZb0r6Q33oYn1ea8P0MDtNolsY3LaOlmVt6COihhf7/Rq
X-Received: by 2002:a05:7300:115f:20b0:36c:a3ae:936e with SMTP id 5a478bee46e88-38ad4a4aeedmr16472467eec.5.1798307682885;
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm25055411eec.7.2026.12.26.09.54.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 09:54:42 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: catalin.marinas@arm.com,
	will@kernel.org,
	maz@kernel.org,
	oupton@kernel.org
Cc: fuad.tabba@linux.dev,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	sven@kernel.org,
	j@jannau.net,
	neal@gompa.dev,
	michael.reeves077@gmail.com,
	myrialsarvay@gmail.com,
	yureka@cyberchaos.dev,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH RFT 2/2] arm64: Apply Apple Silicon CPU workarounds to M4 Pro, M4 Max and M5
Date: Sat, 26 Dec 2026 23:23:59 +0530
Message-ID: <aff8135f718bcc6a27932ce5ecdf94f79d8dea1a.1798307360.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798307360.git.sinha.aryan03@gmail.com>
References: <cover.1798307360.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_095443_909045_15163DE5 
X-CRM114-Status: GOOD (  10.67  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device trees of these Macs got merged for 7.5, but the CPUs are missing
in the lists which KVM depends on.

Apple CPUs do not advertise the GICv3 CPU interface in the ID registers,
so without the list entry vgic_ich_vtr() gives 0. KVM then uses only one
list register and traps all the common registers. The broken SEIS
workaround is also not applied, and guests do not get a PMU.

Add them to apple_cpus and has_vgic_v3, same as it is done for the other
Apple CPUs.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/kernel/cpu_errata.c | 6 ++++++
 arch/arm64/kernel/cpufeature.c | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/arch/arm64/kernel/cpu_errata.c b/arch/arm64/kernel/cpu_errata.c
index 0ded97d7c..c1837dc40 100644
--- a/arch/arm64/kernel/cpu_errata.c
+++ b/arch/arm64/kernel/cpu_errata.c
@@ -325,8 +325,14 @@ static const struct midr_range apple_cpus[] = {
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 	MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 	{},
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index 866385b49..acadf08d8 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2213,8 +2213,14 @@ static bool can_trap_icv_dir_el1(const struct arm64_cpu_capabilities *entry,
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M3_EVEREST_MAX),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_DONAN_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_PRO_BRAVA_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M4_MAX_BRAVA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_ECORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_A18_PRO_TAHITI_PCORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_ECORE),
+		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_HIDRA_PCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_MCORE),
 		MIDR_ALL_VERSIONS(MIDR_APPLE_M5_PRO_SOTRA_PCORE),
 		{},
-- 
2.46.0


