Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB27606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zP3trr1V;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=RBsSxhOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=; b=zP3trr1V93Hv4W
	IcGM8/8NfJXPDUxZOhr4Q+UvO06kX5u48BcUy2MeD9Hx76bbAVI8uQ5xIi2ZU6Ob3mAnRgO+Mx0mO
	RNpoHFzWYfBXREu4PWClA9LFDKP0ftN7XRnSAG4yijJZHuiGLQD5cxyJCTYVit+tds1Xs680JGTmP
	Qei6AdiwoX81g2+0eUMOxKdxFKBj7I6NnYu8YJLA/yHgn0bbuXWn/n/KtBwlLsuwUtWQBVd9fDWO9
	TITeHnXsSC3M+bMkogSX1bHAeOMEdLv678aCPF4sVs/cnyTEdKrz6tEAF2w9gXk7hURu0ADZC+tZ5
	wdCUXqk8rDe7EX37p+Jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuM-0000000Gsz0-3XGJ;
	Thu, 10 Dec 2026 23:50:42 +0000
Received: from mail-pj1-x1063.google.com ([2607:f8b0:4864:20::1063])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbnuK-0000000Gsxu-2Uwd
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 23:50:41 +0000
Received: by mail-pj1-x1063.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso164670a91.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946639; x=1797551439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
        b=MIUFFMIE1rrkFTXQHCjz4jVe9YZ/MT8duoNAugUFoxblX425LJuQBDw6xfF2F9tZTF
         zt+VXrlBcfOHKKYLdwUsTl/nedeU3t7dE6vRhvgrllnOnN27+IHzW6nPQyygGdXdCC9b
         3t4TdlJ6KvXrRo63lQnJXZa0mbx0IXHjEWDkWBS0wLpr0sx36RlxDziW6Na63z1JEvBV
         Y8pzKydQotP4co/XCNNPFqwgrA2UfgdrPAIX5E9DvZ5AslsdMYGeTbCp/Yuj3kug+qKj
         P+elmDKTIoK4L4PLeMsq4IyLmf2ABP7/MZhYD1Y3iZsVYz49OnW5QTKHMOfUKyy+34B8
         v8hA==
X-Forwarded-Encrypted: i=1; AL+hErH8fuWMLsEjzdOJhKLewwFqQ2x3VpDfW/mIcyNtitxcyZjVKllIShnA1UwNthumRrPH3npfn62pxHzuqFUODsV0@lists.infradead.org
X-Gm-Message-State: AB4q+uE2liJ8h3KnrvsO5DROydgBgIku3Jv4aRwIDJFRA/cfiPdODBnP
	5mf8rL/I8T582YWcuFkkNO2rCb49pBZzoq1is2mAVEfxFFEwa6Pz4rDyDxPa7BLjor9+8P0MddX
	oIeS4yVdalqlT8wnf+XvwCyy+FHOYHipKfDGAP2CpoRx2pJnYg7xYB1ErLlmuv9vXVfvIAYuSsF
	HfHAY4zkfUt7BbnesdIEErESMowRDxC2wjbkD6IigJvAxl0ZrPLN1f0Ccc3Tk50RynuRmd4upq5
	k1ZU6Ej2tIAYYiGwxeYk2MZvH7Yjhu8gcg=
X-Gm-Gg: AZFdTZeH9yi31BdnxoiDJ+8oCaE/LSDOohAyB+wbiGfaS8gP3gT0tT9HaaoxdohRR1c
	SzdhO3OpgeXCO9VBbHlwr3tZf7ouHIiaITUnJ+XwMdsgsuOtj41RlnZt1mC2EkvF93ozOBZYl7t
	wGD4bNQu4zkdhgt3mJPIXWk3N1cWLptVexZpUiN8OcCp5E88e5d/O0BVL8NWrDbN3oLWwINgnue
	RMLzO4HUhTust4Tq8xgKBIaYlzWFXGZxsNvltNz8SvU0cBlJPWES1C7Wp+Hg5kY8D/mCw5a6Tew
	wXpErc6XMoIUu9oyaj7K7e3MMwOVdr2HrNU+pF6l4NeUxX6yeogkJNoc9KwX7F6NLHJHvM97wwc
	iXnk1QJMQ7Q4e9DfPKSDq0IdTCtjTaBJcYHeTOkMTcVjsCFGl5mecGBrpseMTu9Zd
X-Received: by 2002:a17:90b:2dcd:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b8ba810b9amr553516a91.31.1796946639471;
        Thu, 10 Dec 2026 15:50:39 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8bf04e0dfsm118429a91.6.2026.12.10.15.50.38
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:50:39 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363763b556so4301541cf.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 15:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796946637; x=1797551437; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jWKhY/FZVsW4FR4pyRyMEynKUQT9ErtfymAoRpJMyBA=;
        b=RBsSxhOu7g/znMqyjdmRSRQvdmTHNDenwQBzoAcjsDu1plb/PWJcuU1vJTwM+UMc11
         ErFFB5J39aQ2hf4QYlpkI1H24LWFKxP4eKTKBebUMBbb3ZSJvoBHaLU0T7i1/jB4nrUm
         u8Op8wBTrHKvUBAUsGYXtUuy508LGrjo7W+to=
X-Forwarded-Encrypted: i=1; AL+hErGPQT+oc+ZaTIW9yQamSrBN1f0rQqyuPNZWMtKgisgq44G2ABfwfvUpZbLvxc5bT06FWDlVgVtHXBzvz572omb7@lists.infradead.org
X-Received: by 2002:a05:622a:1211:b0:533:9754:ec7 with SMTP id d75a77b69052e-55e990daf1bmr21432111cf.46.1796946637604;
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
X-Received: by 2002:a05:622a:1211:b0:533:9754:ec7 with SMTP id d75a77b69052e-55e990daf1bmr21431781cf.46.1796946637030;
        Thu, 10 Dec 2026 15:50:37 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761f12sm4799201cf.12.2026.12.10.15.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:50:35 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: soc@kernel.org
Cc: Kordian Chmielewski <kudzo51@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	linux-arm-kernel@lists.infradead.org,
	arnd@arndb.de,
	khilman@kernel.org,
	bcm-kernel-feedback-list@broadcom.com
Subject: [GIT PULL 3/5] Broadcom devicetree-arm64 changes for 7.5
Date: Thu, 10 Dec 2026 15:50:18 -0800
Message-ID: <20261210235020.1277655-3-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
References: <20261210235020.1277655-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_155040_640487_192203F7 
X-CRM114-Status: UNSURE (   9.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.9 (--)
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/Broadcom/stblinux.git tags/arm-soc/for-7.5/devicetree-arm64

for you to fetch changes up to 5922e72ae0d52c4776094ec1068993d1f1647697:

  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1 (2026-12-04 19:55:28 -0800)

----------------------------------------------------------------
This pull request contains Broadcom ARM64-based SoCs Device Tree changes
for 7.5, please pull the following:

- Kordian adds the TP-Link Archer AX6000 v1 (BCM4908) board Device Tree
  along with its binding documentation

- Gregor adds the reboot modes to the BCM2712 firmware node

----------------------------------------------------------------
Gregor Herburger (1):
      arm64: dts: broadcom: bcm2712: Add reboot modes to firmware node

Kordian Chmielewski (2):
      dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
      arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1

 .../devicetree/bindings/arm/bcm/brcm,bcmbca.yaml   |   1 +
 .../boot/dts/broadcom/bcm2712-rpi-5-b-base.dtsi    |   2 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile       |   1 +
 .../bcmbca/bcm4908-tplink-archer-ax6000-v1.dts     | 113 +++++++++++++++++++++
 4 files changed, 117 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

