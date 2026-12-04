Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AB9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rF2OVHJx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VLjJH9JA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=; b=rF2OVHJx7O6lADsPk98MZuvmz3
	Pc/Uq9tUcoGaJ+IXZN69xwQmuAdxHrRDQj2nSJkGtvZNd5Lc7S0OBoeGdE68uyXV1YKUMTtOabK9X
	/p1uaGDPlKy45KvSl6DWn74CHvDC9Nr5JZHG4tGhsUergnilr0umdzXb9eencsDPKljLuNIIYFbf3
	H5DrebPaOMAmCiMyuOga4Mr5rlODFfLDwdkz40S8nfkVVFtoulC5hXHCYaCK41CMFRq6YMqROGF/V
	6JU+us2NyR1rl4+DMjZx4D8QbNJq5mZR4OoUe7llwZH2uShCo1+e/q5pEbyrUpGimZxQKaAoTIgxg
	5DuyhzZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZp5-00000001QlV-1p7Z;
	Fri, 04 Dec 2026 20:24:03 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZoq-00000001Qkc-0yoe
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:23:59 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-3874cf36e63so1831637eec.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 12:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415826; x=1797020626; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=VLjJH9JAWtZWt9kwF1Mbscv3qJHCvMmSTkjGdqYzrT9bnXyHDPqoJbqOmzOyd74g4I
         UiJw91lmbVxedaVH8rKvB3uFLHc54rkpS3mmgmkad0tAqWMRbctOPJcPxMhayd3C411a
         qhrlJU4GY66KmRjXZZSb0WESI580CmgUUKPhudlI55G+5TywMNcrEMSv6TSAk7jexIUo
         n4MOy/+RSkCB6+vB+ZkB1Klsc+eRt6gkXCfZBPnPbkxvntPVX0rulRtouHDiWfLLhHAP
         UvaBCfSMFkz5/eDPwp2oqzjgAaiukEWuhEKeNH76l3K3LjvcHyh67wquiT/DBDOkzFSr
         V0Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415826; x=1797020626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+7frq3YTeco5ndla6TBwTy5OyrgPno+u5rojh8eNwk=;
        b=IgS3aYnfFnRZPqK+MpH1hfaE24fsa+U1icga3OHxQQ0RTrYyVAmz9rKFk4KOsyn6gh
         d7NTAlW2HZOzsK88911TvE2TSOxItLEfBhMzKDcXCzgiyKfTg9E2RIgKfRlzojNUQvIf
         Gd/H37ML+cVVWNlftNRbzaTIDDjSWdJwZ4o5i8+RkRs5Rw8OvuWc1JTIXRhNI5uwNfh9
         cQolk9eCFJvvZ9lyMA8D0fAlqCb8UOtX4GRGbfnL8rVcigB/XIWMui6XawYNMjoMJlXA
         DKBYy9AnDBtBuu0jxhhR2B/EiKE88P+YnW1+VnvBWZ7Vq3LRh/6VwfkLhk3WwyKw1R4t
         3KCg==
X-Forwarded-Encrypted: i=1; AL+hErHSzGKXNeIvHQLQZ3iIvii5RDcsVz43vlql0jRK6PhfHnm58Of+ZeiwTipCmtqcxl3CkFQXBUWsRkzxBJJhK246@lists.infradead.org
X-Gm-Message-State: AB4q+uGysCALMgQASoTviOOigHu9hNTRKZEl3KNqy1KsElpFUW8JTMTE
	OjKv2RQ74EQgjDzQRUltZKQQFXryJzbhqE/GT4qWyuKZJ9TG7sQoVYaj
X-Gm-Gg: AZFdTZcIt8uAh4B4jjdktNLp4Mvnns6eDsoWEx6NT51ppIWNXZqFaum49QCZa+/v9AG
	Y3Ti+aO3ftKNXvwPQdQgVfk195IuMKTeCbFe51zCHNnaBAP5NmDNbOBI6/4jIIynIsiDmwJxGKz
	cw+bqT1+P+8XLGwVyByIUJetruCAXrAyJHfBr9RoyMRFuRn1j9XKKsKnJHx/w3ZIHKnx1IVt1FI
	yN5BMOmrkA+hh5CUdMFHi2UKChZrIp5USY20wiTFocQKIqFNPXVkBC2BDwdLefMWr0+Xg+YAo3j
	Kh8erL9Maussj2YsOq5YGSvnEFN7yq5Hle2/y/Id1X0eSqXvC2pcm89hDE7xCDLmuXyYQF+51Ff
	QTik+LdpTeFO1sFCQ682Mj6Ou2Hz8O4CKpanH+Omg3jhlFrX1D5K29dBtbsG+pT/s1fljbY+gpd
	mfF/rW0yR524Bxc56gLFUibky1mDA9fTwWyklUR/umMKwz3Q9/vIBv1Y6oVAPMHasxZeMof461i
	PDarRLZG25Z56Ri+LgZ14ioLN7r8EmozrO6zk8vWog5FlFvaFzWsGCScDvRfh/dXx/0Jr74zOoY
	gNTX1uodJTxymKyd4kSRRfswipIgs0qFCm+N
X-Received: by 2002:a05:7300:fb8a:b0:36c:b7b4:407e with SMTP id 5a478bee46e88-387521455e9mr3754582eec.22.1796415825543;
        Fri, 04 Dec 2026 12:23:45 -0800 (PST)
Received: from DESKTOP-NM9EKIA ([2001:e60:8509:32cb:87b:3644:198f:9c15])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm11037749eec.25.2026.12.04.12.23.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:23:44 -0800 (PST)
From: Joonhoe Kim <26rote@gmail.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Sat,  5 Dec 2026 05:23:41 +0900
Message-ID: <20261204202341.1456-1-26rote@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_122348_272180_7BFDCEE8 
X-CRM114-Status: GOOD (  13.03  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
AMBA bus reads them to match a driver, so the boot stops there and the
watchdog resets the board. Older firmware on the same device allows the
read and returns 0x001f0e04.

Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
device is created for it. Boards whose firmware allows the access can
set it to "okay".

Fixes: f73959d86c15 ("arm64: dts: qcom: kaanapali: add coresight nodes")
Suggested-by: OnickerMeow <277483795+OnickerMeow@users.noreply.github.com>
Link: https://github.com/joonhoekim/tb323fu-linux/issues/9
Signed-off-by: Joonhoe Kim <26rote@gmail.com>
---
Changes in v2:
- Mark the node as failed instead of setting arm,primecell-periphid to
  0x000f0e00, the ID that commit c8ea5f41b421 keeps out of the TPDM
  match (Sashiko)
- Drop the dt-bindings patch, no longer needed
- Link to v1: https://lore.kernel.org/all/20261203145953.1889-1-26rote@gmail.com/

 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bfb..aa42f236a6926 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4768,6 +4768,8 @@ tpdm@10003000 {
 
 			qcom,cmb-element-bits = <32>;
 
+			status = "fail";
+
 			out-ports {
 				port {
 					tpdm_dcc_out: endpoint {

base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.53.0


