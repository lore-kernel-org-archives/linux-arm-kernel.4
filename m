Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D376606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 17:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JXuY/TOu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NAZSDOmG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=; b=JXuY/TOuGtV2b+3/dMubs6k78x
	OarKkYusalCP/Jj57pdmHx6E5f+Hir09TgWBXuZflhNcNBrs8FpX5NZYTWVVWvaRwSXpoBjO78AeL
	XeORwDGkr8w98HykWaX0I4ER56W3Uaxsmo14qRLarjyUxGcAV6vQkku1yyg2g9vBmCxuu6r/7aIK7
	a5oxdYMlaWAOJMUPU3jHKFDOwdwjuTx8EbScE6DZrrtfOeBjrgE1OSHHFajqMOAMbd9j+S4iWF9Tc
	GdmrPGxfztSnMXdaVfarTJwWhf0ERJeWhoIvCyCISesbXKIdTvbjG53h19G0uP3gbW0JH7W+I/+U/
	U37qFK5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGL-0000000158Y-13qk;
	Fri, 04 Dec 2026 17:40:01 +0000
Received: from mail-qt1-x82c.google.com ([2607:f8b0:4864:20::82c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZXGF-0000000156x-0lDT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 17:39:57 +0000
Received: by mail-qt1-x82c.google.com with SMTP id d75a77b69052e-55e18e70eb3so17926611cf.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 09:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405992; x=1797010792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=NAZSDOmGqhn07w3gQA/MYr8GL0eaisOFfrOTbzvugJOyoYJ0uKgw51Q05axmWYNxXZ
         01dK7tBMgaUDwcblqOhoSpAXvwlLb6mf+wY5v05jqQWbPYQMAEEkwb0VKf8zsyHKROQW
         3KOXOuDO5J8avFIr6AOzsdJQKOQclE7Rysg3M5XL7fMbInhgDfwHofJ8E3so187BAheI
         sQXSemiuNZj4llo8BbRHx4YhS/WO6knr6kHUI4ncEjfWe445rgvQZHIA+iyqBU3w0nhA
         kLVlCMErE9d8ieBezynmeZmzbo1YYSLkCQ5oDMs66O9/Yc7U8JPkFj4b8zU/8o/Ahlbq
         APuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405992; x=1797010792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S18Gz7HD8RmKwgw5iunQo7uc/Gkfrq0mUEXQJgBlrXM=;
        b=hduPLmm5l6bpXvr5AmM0Bkb+oFBfya4GXQN1zhDhBKELa8fie2ktFjTzCAR5XPJ+Bb
         SWtfY3eQxJ15hZViWCzV9UjFYUJ0LReagt9xGdDtZO0DMcYyX9QOkUoKAX3JvZt/BPwX
         1r2aoaK/A8p60DxVvhT3a7VbWMXLZn0Q3G4D5uEko6+QTkkLwtFBeSWWtPVF/onJTWrh
         AXh3bThFMjRCX4J5EeQ/1RIC94FoqY2pyKfDW3tDiSY3dJHmxiN1O0Nl8kZo/nWKd7dA
         pt6IYwe2OETP0YXU62mm73f9rayvtR7udLIabRH3YlnzCny/26/C9z6B58TmIZT4O9B8
         Fsyw==
X-Forwarded-Encrypted: i=1; AL+hErFbPUYv7SNPRHfJclFIcgkcfirgu1wQvZbJNwpPjIKjgeURUgLwGl5d7u7siFAZvAeYwcqQBl9YqfnT3HtwDSmA@lists.infradead.org
X-Gm-Message-State: APuU4Z8xrh7Ctu5SItOc89177Gd0UqmIBEeVwziJN5uNqoGsxuB0bv3x
	7LKCe1Jdt5O0YLh5g80rT6AafuhQrM30fjqWYL6KED3V3xUwpB+vrRYq
X-Gm-Gg: AZFdTZe2KpMAUypIOh0YtbjoOO+SONMHZRibvqxYXWw2miEZUlMYh/dkFs/MmTb0Eue
	odVuwX6ShJF2OOq+B4rBm/YAEBcODYK6Es6Ug/6+otzkSF4B1aslsOL7o4y10JzwdWnpvcFJud4
	fPIcOf4GR5muytwXhlFp96aRv8py9SqrG3Ysspi5Xka32iLm3pWvWLLvmQ8NfLM+lBPkl9Kl7TX
	lcDyhpDKpAmKY2pV+7NYAN47LXA7kGlRj1wkAeMD2AGJjqIN6cZcb9kqxR3Y8/nnlxYXaYDYjow
	F4Fcz5QG/XIR9PAeaEqb9f2TiMkNaRPS9LKc43H+9CFmTEX+EjsDE89w5n3JmEZAxE7FG+iMoSW
	u0qzR3kF0IQRSxyaaWeZWsn2t6lTaJgdQbGRc4+8Jn795sQm7eas/fT5HBeV9UOSDfeIq2ahdeF
	+pL84yzBHvRCKjlkbdsMhQVC5SPRg5YS7dphZSYp8mjlRwxzThUXe/rUWXz6Vzup6hWmo0tXVzs
	mx8fdP6TuGY/+VyFrT+IzKh8vGbDU49hQZj99IWI3jsiRRGj7sdHqwGC8Txqg0AOpFYNPB0AHX5
	xG334LEWRoJ9gPpvmtpfyCgBPnyrQPr/w4TEbgyw0nCwyH3JHqokrP1raAJ9JZEFDY81EPTWXna
	+W0g3ZpckSitWiggeem+T1aF9yVU+VscGIwKUMDhTjvn4c2lXYkaEY5/L7l3On6Apzu5z+/rX7I
	a/DECrnAKZjQDcuPibK9i1tUbXxiyvOpAODSAG2eJNgGsETsW9Q047ZYb5rfOnjzpXF/5r+cWp4
	fRvZp7KCgkARwhmhuN8cX9Yr5l0+mVykDO6ekoMbaDuF2kTSv4bIJ4MA1xlo74LpQ==
X-Received: by 2002:a05:622a:4806:b0:545:31d0:a4ef with SMTP id d75a77b69052e-55e38d6396emr42348211cf.55.1796405992469;
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:a8d2:f87e:174:7c95])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e8d35af6sm12317496d6.16.2026.12.04.09.39.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 09:39:52 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Jesse Casco <jesse.casco@gmail.com>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: defconfig: Build the Qualcomm CPUCP mailbox driver in
Date: Fri,  4 Dec 2026 12:39:50 -0500
Message-ID: <20261204173950.21188-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_093955_229582_42642919 
X-CRM114-Status: GOOD (  11.42  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the ASUS Zenbook A16 (UX3607OA), scmi-cpufreq and scmi-perf-domain
time out when QCOM_CPUCP_MBOX=m. The first SCMI Performance request is
then sent after PSCI cpuidle has started, and no Performance reply
raises a completion interrupt after that. BASE replies still interrupt,
and cpuidle.off=1 avoids the failure.

Built in, the first request goes out before cpuidle starts and cpufreq
works with cpuidle enabled. Build the driver in to work around this
timing dependency.

Link: https://lore.kernel.org/all/20261110200511.71673-1-jesse.casco@gmail.com/
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
Boot-tested only on the Zenbook A16 (7.4-rc1 based). Build-tested arm64
defconfig on qcom/for-next, where .config differs only in this symbol.

 arch/arm64/configs/defconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 5e14fad..374f7a7 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1516,7 +1516,7 @@ CONFIG_BCM2835_MBOX=y
 CONFIG_QCOM_APCS_IPC=y
 CONFIG_TEGRA_HSP_MBOX=y
 CONFIG_MTK_ADSP_MBOX=m
-CONFIG_QCOM_CPUCP_MBOX=m
+CONFIG_QCOM_CPUCP_MBOX=y
 CONFIG_QCOM_IPCC=y
 CONFIG_CIX_MBOX=y
 CONFIG_ARM_SMMU=y

base-commit: 57b1238da520b03793b7705b79a8eb233b7f1ad2
-- 
2.56.0


