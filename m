Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D36606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ARFobsYa;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=NeT0vPTG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=; b=ARFobsYaQFos+B
	D3OnWxng/6fQIYAcepvJ1Y37J0sbWEhBD6lgktWb8Sa8oEY0CjlZ4N54EaRaA3RGbDqfFDDuF2H3F
	hTaMb9SMWJ8frgm4wXRQ6f8tJj9mb719zOo2mnIry4ylBQY0USBpmwPakitbELxx7zyOpgfdoQtIH
	xDn3RG7nnAIgBlS8TSZD0esigWZGljbWCljFDFrvU9yun3TFhSZ243dKqYJck2YaR9RDr8UZVjGYb
	dtUmmPI6APr96Jr4M1ebLxUHiOIU62nVzD/XAbU7tVCRhbSpml8AHH6tYz5HgesgqXCxIYDUkpWB+
	2cZmuUZmBjQCAWcvLYSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSud-00000004kbL-1JeQ;
	Mon, 07 Dec 2026 07:13:27 +0000
Received: from pi.codeconstruct.com.au ([203.29.241.158] helo=codeconstruct.com.au)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSuZ-00000004kam-3r5B
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 07:13:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796627599;
	bh=+vyCg55GbUNnJF6a34bvOz1TSwi9n8VUCLei/pZQrKI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=NeT0vPTGL8O9i/PeA+qcNczjy2V5kTr+RUnMAD7gpxe2IRszxu2ktqF1YYN+u97xy
	 KJ669071GMJNc/H/lhKzZnNcUrE7RgN9gk/bGKqgw6KZbcHL9vdDciRacP+vuxL4MK
	 PdnRYQLxrDw3miofXtSR7MsS4+hgQdhv0CEKXODnqqhIZErfMsDubsh9Tu561smuYR
	 WMLJd+QWgpOEFPsTG8pvR4oq/AdHfYThby30wswXNj1aRU3uHYSt129q3uJuX/2PlB
	 PUP0xqHhPBajMGi9Jt0iFSpb7DWX1rcDyDCB4l+6OSRdKe/N6RMVG+IMQ0KEODR/y8
	 KI2TasNewwt6g==
Received: from [127.0.1.1] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id BE75760349;
	Mon,  7 Dec 2026 15:13:18 +0800 (AWST)
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, 
 Kyle Hsieh <kylehsieh1995@gmail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
References: <20261111-ventura2-dts-update-v2-0-bce5b5dafc1f@gmail.com>
Subject: Re: (subset) [PATCH v2 0/5] ARM: dts: aspeed: ventura2: Add ADCs
 and GPIO line names
Message-Id: <179662759872.3456342.15905012529434428988.b4-ty@b4>
Date: Mon, 07 Dec 2026 17:43:18 +1030
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_231324_156458_B4FA0C4F 
X-CRM114-Status: UNSURE (   9.16  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 11 Nov 2026 14:14:41 +0800, Kyle Hsieh wrote:
> This series adds hardware description that the Ventura2 devicetree
> applied from v10 [1] left out. Patches 1-2 add the LTC2305 and ADS1015
> ADCs. Patches 3-5 name GPIO lines that userspace uses to detect the
> COMe module and to reset the USB-UART bridges and the 88E1512 PHY.
> 
> The LTC2305 ADCs use their internal reference and describe no
> vref-supply, so patch 1 depends on [2]; without it, dtbs_check reports
> a missing vref-supply.
> 
> [...]

Thanks, I've applied this to the BMC tree.

-- 
Andrew Jeffery <andrew@codeconstruct.com.au>


