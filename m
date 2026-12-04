Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762B1606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bjZiBQXh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSpeShDd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=; b=bjZiBQXhy7e2vA6oB6wSQHKAIM
	7uVOcEe2GVLSN1fLRWiV0WBzusPz/OiJWV7986CHfK4Izd22NA2VTLH/K3/PobEFuzqvYaEbHox3+
	6HvKOXj2Y61chfN3zXhskZsQwgV1MztGD+PdBorm1ji5yEKqiGmI5CEGyGAgfDUR2E0FqjHlYV7Wj
	Rh+lol4WIvga3UCR/PJTWhvtsC0p8nREPdSGNqp+RMG79btDygGDDEwUaJHPG99itSTHRdcfobLwN
	PEzTFdzCgZ3URMZgHKwEz22qR1AsuEjh7ulAWTznjKpxadlHKzT7j6FBMclbHEamS+R2Ce/owD7St
	UNgCeEeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTO9-00000000PKs-2Y1s;
	Fri, 04 Dec 2026 13:31:49 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTO0-00000000PJH-1uYI
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:31:47 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so6561945e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 05:31:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391094; x=1796995894; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=MSpeShDdBGebeM6ruied+uwWatwfj9x0lnNniwDxjHj4eiKt0eHIIR+W2AlptNUMrz
         A2DnVOCavQ+Mfp2mJdC/SQMRTHE+zL4ESBgiSVOaP0ZKic8y3dkqjWrRHUxhEx8bOuye
         m1jOlH8NYdM5NQlVeVywyFRYRTKzzhJQkVH5DK99X4KfrvQg22pD57YKj3AzqQ2p9hFB
         48fx6TL7X4hUEtrMLcqVrVtJqcNZprkUW4CswrP/syfFp9ZSrxkEgrQi+ClSXjCSASLv
         tfbtN3KFiTqwumzNyTpyYQ0hJ+cJFa4l6NrfSdnqecELd312vIjU+xgZ3jKXVZm92s/y
         AsCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391094; x=1796995894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2DewvG7Fm2AaW4OaZIZ68qPfV19Kt+yBqIHtUXplDek=;
        b=Kn5lc7gNwc35FCfH9xF8Ay8RJVicE2E6sQ2ofCwctHkPvy/hIrcxlOJGL0wCuHrgIa
         n7wvUkyu+JTQEs/zQbr38IGTKDtRBbtnr7mYB32G+UHfQsL6ihCdhOCxiR0nosgRmgwD
         JuOYbIuC6NouqR9ND4/gzz/H47qlQ9x+TTFKb+OpaWmx09BlzCg633GHGqstaJWHhArJ
         657M61H1gbfigYDoSbFKBA71b/FZUf0dP1Um2gXmwoe9oh+ej2Ykv95pDDQhfsyyTSMb
         hEPpwENtccV4vOxEaX9sohbbRlmuWFQFXTYCVvxBZ095SXxrTBouCs2npHKvBBD1fyTk
         NJaQ==
X-Forwarded-Encrypted: i=1; AL+hErG15biLZuwoOSxSJjdJss+GiT5OwMN6p1q8ltZOfFmBLYd7gd6B21ljfGNgS9RY54JtiK7nWybBxac6bpt5eUA2@lists.infradead.org
X-Gm-Message-State: APuU4Z8TdisFFrobGtBIVWyjh5aEU/Z/2BF9qzTDXvWsWLVanZI/wkp4
	Tj6HHxYTykP3wvK8sQSDLAfVCwnbbMYLgGNFh1R0N38Oa8Tr1UaBledQ
X-Gm-Gg: AZFdTZcSLBBDOT/JoeM4WEmRF6nUAabU1SoscaLnXSlGKuWik1sUMUbNuM02gWVRR7m
	ag1WvEf6tAPI6wkofooAQHwBXyVoPUelDpxkQfjqanWI1wmP4F84dPyZydkI3W8UYtfdx26E2uy
	DWHRUmHbvLZZmAwezjw03h0iJOVnEQOszkOAJYmVXU9HugeXRlst5n7SEttMf4O9nKC33/WeGSD
	IDaEl76+glFdyfPdaXf5yHfzCTturWcJZS8MptYoVmtwPTiV6s+3MloG1iSujj7+43w9tnniVs4
	Af46wFlYlddU2M+FLsb0VtJI5lHJJWZdajYlYo8Fj4z8GhNzsr7w4A4K4GqtURLZD3WX0n7Fs7o
	CWiCbpltqccdi8VzVosOzqfoII2AzW8tQdWY0uTpfRKzgmSCsRCUbzVxzkHm5uZ7eiK3EmPpS7+
	U6un3n5FG4G6FbcEervNADL7n0FGfVXvPV9S5C6+Y7tP4S4X8V4kKw1SbHdFKCe1N3+aXB0IJqJ
	LMpnedBSOJyB8Y94948RCN3LRS0s7jMvK9w7G4ATIxYzEE5XOXrKQwfanHNyTV0LchihhMjSqED
	6gruiZ0EUoy+c6LMeSwLGdl6qqWlfs/9U204e2zj+XGrQhBXPCw2qA==
X-Received: by 2002:a05:600c:628b:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bbeb8dc56amr36981665e9.20.1796391093741;
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([2a02:2f0d:d408:6400:4cb:9010:ca11:1cc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm37826635e9.0.2026.12.04.05.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 05:31:33 -0800 (PST)
From: Lorena Tanase <tanaselorena3@gmail.com>
To: bjorn.andersson@oss.qualcomm.com
Cc: dmitry.baryshkov@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	linusw@kernel.org,
	arnd@arndb.de,
	luca.weiss@fairphone.com,
	ebiggers@kernel.org,
	michal.simek@amd.com,
	sven@kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	tomeu@tomeuvizoso.net,
	frank.li@nxp.com,
	daniel.baluta@nxp.com,
	linux-arm-kernel@lists.infradead.org,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [RFC PATCH] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Fri,  4 Dec 2026 15:31:16 +0200
Message-ID: <20261204133116.22874-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_053146_692982_B2CF6EFB 
X-CRM114-Status: GOOD (  10.50  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the DRM accel framework and the Arm Ethos-U65/U85 NPU driver
as a module, used on the NXP i.MX93 board.

Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 331ff5827dd6..0565af5624e4 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1089,6 +1089,8 @@ CONFIG_BACKLIGHT_GPIO=m
 CONFIG_LOGO=y
 # CONFIG_LOGO_LINUX_MONO is not set
 # CONFIG_LOGO_LINUX_VGA16 is not set
+CONFIG_DRM_ACCEL=y
+CONFIG_DRM_ACCEL_ARM_ETHOSU=m
 CONFIG_SOUND=m
 CONFIG_SND=m
 CONFIG_SND_ALOOP=m
-- 
2.43.0


