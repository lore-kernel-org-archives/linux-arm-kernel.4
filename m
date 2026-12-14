Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3070606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yEOzBtSu;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=nk+tGxcE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lAJThozmnYW4gm93yLl1nXhsrNkNNqLRjb0T2RM+7rc=; b=yEOzBtSuBIb38J
	h5yqUWjvIInI3Z9FDYV+KMLc/duti50dEQYbC8ykHr2gIsst8QYkrdAlN2rYhAWaVQ4HLwm65dG9E
	Z4JZYBQiohvUHgYjwOQRRP8/RUZThE4vJVdPBqVygqupN3rndkhXfcJ4QC/MQx2MtYEL+OIJRptj+
	apXlyBttjRGR3dWYGvXsGrTxyxjr4ieYB3EAJeN0gkhfHvVXCNcA0jIP1TvjtGsr0OiEoF8sbtQEJ
	Z/M9cJ9ljQAOHyK1OkxXglYMnmuZ5P3VYiNvypaqnW1sNSluxompVmMZLiCgWF7qWgS58IOegmvmF
	MZ1xnhJRFyvE0lisCyZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDY0-00000008y3U-38dK;
	Mon, 14 Dec 2026 21:25:28 +0000
Received: from mx3.molgen.mpg.de ([141.14.17.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDXu-00000008y10-3DA9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:25:24 +0000
Received: from [192.168.0.21] (ip-095-090-243-030.vkd79.pools.vodafone-ip.de [95.90.243.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 2E1104C5E4F563;
	Mon, 14 Dec 2026 22:25:10 +0100 (CET)
Message-ID: <7715bbf8-dae9-4d46-a071-8ededde0f711@molgen.mpg.de>
Date: Mon, 14 Dec 2026 22:25:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] Add the Exynos7885 watchdogs
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
 Guenter Roeck <linux@roeck-us.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Peter Griffin
 <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 David Virag <virag.david003@gmail.com>,
 Umer Uddin <umer.uddin@mentallysanemainliners.org>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
References: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
Content-Language: en-US
From: Paul Menzel <pmenzel@molgen.mpg.de>
In-Reply-To: <20261214211201.1020786-2-pmenzel@molgen.mpg.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1797283510; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=lAJThozmnYW4gm93yLl1nXhsrNkNNqLRjb0T2RM+7rc=; 
	b=nk+tGxcEDUdLvsNtjE0BwHs1Gm/aaLMWTK+enyg0WtVSuF+uiYMd/yem8HCvHpOeYeurXVV1DzNZ
	62zAfQXul1pDdsN/gKNfA+b/SaT7Kmv2rECPE0ypaudLMPNcaf6xD+Xzexfx40FL9go5z7KGgakiUx
	y/F6jt1vrBaI/QkpSLStnsyxpGH+PuxnZtFBlMMdBDCpdIkF/4gA7d5QLTU9z2lnU8oZ04eWVvVWOe
	FgIFdL/qAeAIosXYeEvcJvZ/g3WRjdQ7ZV5zCv52ZG/0uRVByTxe7KMte7MVsuA5LUN2gc3pAM6o6B
	ipTYTvfhSrLyRLWT5LRWhb5nh4FE4Wag==
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_132522_963574_1D59A3AE 
X-CRM114-Status: GOOD (  14.66  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dear Linux folks,


Am 14.12.26 um 22:11 schrieb Paul Menzel:

[…]

> Changes in v2:
> - Describe and support both watchdogs, selected with
>    samsung,cluster-index, instead of the cluster 1 one only. Sashiko’s
>    review of v1 asked for this [5]; the cluster 0 values are measured on
>    the SM-T510.

I sent an outdated copy and missed crediting David here. He asked for 
samsung,cluster-index too [6], and he found the same cluster 0 values 
(SPI 232, PMU bit 23) independently on the Galaxy A8 (2018, jackpotlte) 
[7]. The “(Sashiko)” in the changelogs of the three patches should read 
“(Sashiko, David Virag)”. Thank you, David.

David, if you can test v2 on jackpotlte, a Tested-by would be appreciated.


Kind regards,

Paul


> - Patch 3: “Add the watchdogs” instead of “Add the watchdog”.
> 
> v1: https://lore.kernel.org/all/20261204174814.453359-1-pmenzel@molgen.mpg.de/
> 
> Claude Code (claude-opus-5-5) helped with this series: it looked up the
> values in Samsung’s kernel source and device tree for the SM-T510,
> wrote and ran the probe of the cluster 0 watchdog, wrote the changes
> and commit messages, ran the checks, and ran the tests on the tablet.
> Each patch carries a note saying so.
> 
> [1]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/tree/00e4b9481434f9b0b644925a9bb2feaf3940219d
> [2]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/drivers/watchdog/s3c2410_wdt.c#L181-L200
> [3]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/arch/arm64/boot/dts/exynos/dtbo/exynos7885.dts#L1976-L1984
> [4]: https://github.com/gta3xlwifi-dev/android_kernel_gta3xlwifi/blob/00e4b9481434f9b0b644925a9bb2feaf3940219d/include/dt-bindings/clock/exynos7885.h#L55-L56
> [5]: https://sashiko.dev/#/patchset/20261204174814.453359-1-pmenzel@molgen.mpg.de
> 
> Paul Menzel (3):
>    dt-bindings: watchdog: samsung-wdt: Add Exynos7885 compatible
>    watchdog: s3c2410_wdt: Add Exynos7885 support
>    arm64: dts: exynos: exynos7885: Add the watchdogs
> 
>   .../bindings/watchdog/samsung-wdt.yaml        |  8 +++--
>   arch/arm64/boot/dts/exynos/exynos7885.dtsi    | 24 +++++++++++++++
>   drivers/watchdog/s3c2410_wdt.c                | 29 +++++++++++++++++--
>   3 files changed, 56 insertions(+), 5 deletions(-)
> 
> 
> base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328


