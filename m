Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D77606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZAojzFZ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D28gCI5w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=; b=3ZAojzFZwTnnPdwTiHr+dYUlz1
	oyDKVo7yLdHu1Q0yMFoBxMaKXx/1cJATe80uhxOldclqWxvteaJG/KTqtoIi7DMz7bCt4vnMJpcuA
	Q9wCk22Rv/7IUX12S754s8ttTJYAbvhq6fNj426EZZqOxFTOrBdtp/fFeVnDqBPKFw9C92+bAYvU2
	i9+7pu5wkpNcWxxekG7Ffx/IuNA8OKVY8gwOnsvtVq1QOM4Uip90IkCN2+7VBrPaTNfSDHlGa+n08
	hmkXhfMTUhtQX59/3Pk2FTDcYdF3odsx47Ywmn6nAfIntiCkFFm4Z0uFKukOXnyixfP2HOMuRnUlC
	ZoeHZU0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYBh-00000005hGd-3LZE;
	Mon, 07 Dec 2026 12:51:25 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYBd-00000005hDm-1JEv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:51:25 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21814055e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647879; x=1797252679; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=D28gCI5wsKiBfOqo+rmnh/j2XB1cTuWdGSn95558Vhv2frxlLDdrwZ1pLWwzEvmNyp
         BKETdMaza0trweaegMVFinnYGiJ7YOmI3nxI0aHjQ1lcFnet+/dlnjruOc13nncUrCJy
         S2JQTRJk1BGdG+UIaJdgV+PuL61ne5Oz9fxxJwEZ7tEFMpG/Y2tvvOxpoKQ2ymS8GxQ8
         4G+BnWPe8ovCC9+/n00phN5T85lmZIeCIm8pn/nb9hYopinqGKse7xUYiBi0MPPM1rar
         SyUjC/OIBGxi/7Nz3ARuGaAgFZkbA3zmZgBv4dgJ2Y09A+fTfW1cwuM5Hh5UWjWG/5gp
         q44g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647879; x=1797252679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+rs6oCwVlrIdzchi4q23YtIiHFTAvNDktchlsJmi7Z4=;
        b=ciTzSyQ9JuYlJ9PIvlcmGn8tEsdvt3HA+dOo6RZMYfMdjoTCxgBsOH8+92eFQ5Xd8v
         BpaFHC+x932kepwVNZi93aDG4KeBciFL6uIqlH7Qsi4wvbfI6/GtjaB1peKLAGI9OA/A
         epJllP2MoL9ovhWEdttbA71/tvYN0rL5DHieYtvfvgYWL9up0lFqFMtet5Dh2qI4CDXf
         Njb98+r3lqRUwVT340c6RcUiZbuZuP2M6Ff97cZsQ3EItjEWSomUZgOpZFjGvAC8Jj4+
         lzhPtHc2FsPf9GgtjAp0dd86DsOb+EEie4kd0HJbU4yITCqqfEIOvGthmcJUuGrdwPKW
         9zgQ==
X-Forwarded-Encrypted: i=1; AL+hErEqpj86phtBRMGeU0REFdXIfz418/Kz0PsdkdSW1bzwYLsbSt1l37p7ifISfamz3cKnJdMqHwQUkEz7o5c7yOI3@lists.infradead.org
X-Gm-Message-State: APuU4Z/V5sD5WBE/Wdw+ocsYDOQkHbUNTWVysuYYRRsEvM+BKjO33oUh
	c204v7vjRvRRrhmBfRFwsyy5UJ1SMUgpRfctmt2+N+KzhGaoAcKUU38D
X-Gm-Gg: AZFdTZd286Jwy4ruAI58lwI21ji4FP6gGo3AqRoipVMtvjLs/vOJhcG99FV2CTU061T
	mpavRPUmRNzHODyhZB2ivOUlfzlzBgFrbPX6QC7jC3SuVHblcPZtquPlyhYg0psGtMzATiXy1Rs
	cmPhH03hDJ6qKA9kriYSoOQwPe2DCaELS2tKSgdK9YSaHVB8Z9SM0S7wAu2tCfCx12I2Qd6zXrI
	KYtFGfWBYQyC+tPC6g5SKRE2RqWzPct46DtQuiMPYM4rsYvv0GSpedeXgUWXIgz18QA/rEuSRgM
	nKHPtl7Kw6U8BWFLKgAn+KcwGcSvRO3RBVDMASEq8skDm/2UoIa4lw7roy93hiAzQji1w4hK4dF
	tTPnYKu0TjNKCio7yU7WmBne/NOO30C2xagehzVlvpudFyw7q20b2oI1R1ME+dZCooeVxFpE+XC
	JAg8NyjpzBHCrmnWsFHx7Pqc3SWAnh/FYg5o8N9db7FuyAeDmYdSeGz/yAR0CWt3kRCFdIeM+m+
	IfpPtnm+nt5ObtjIzbXumLmmPqUNx/hUN2U/jrrCF0ct6a4tO2Ay6aNsucswvvI54SNeb062YM+
	AzV+Cw4R3CXSGKseIsbWH8394SQ8qv7IoRpG7GrB41zg1FPd
X-Received: by 2002:a05:600c:354b:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bbeb8d43eemr206726885e9.31.1796647878933;
        Mon, 07 Dec 2026 04:51:18 -0800 (PST)
Received: from salem.tailf58dcc.ts.net ([86.125.23.23])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm530297f8f.42.2026.12.07.04.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:51:17 -0800 (PST)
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
	robh@kernel.org,
	dri-devel@lists.freedesktop.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	Lorena Tanase <tanaselorena3@gmail.com>
Subject: [PATCH v2] arm64: defconfig: Enable Arm Ethos-U NPU driver
Date: Mon,  7 Dec 2026 14:51:06 +0200
Message-ID: <20261207125106.11928-1-tanaselorena3@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045121_359038_032F07A0 
X-CRM114-Status: UNSURE (   9.93  )
X-CRM114-Notice: Please train this message.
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
as a module, used on the NXP FRDM i.MX93 board.

Acked-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Lorena Tanase <tanaselorena3@gmail.com>
---
Changes since v1:
* addressed Tomeu feedback, modified commit message to specify FRDM
* dropped RFC tag
* picked-up Tomeu Ack by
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


