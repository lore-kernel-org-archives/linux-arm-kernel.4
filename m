Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABAF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cuZc5HKC;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fkgfawVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=; b=cuZc5HKC74IW+oJV6K8rr4/NSj
	DxGKoY8tlOTnrM6i6Vf2vyxH0hO5UjL9Y5aEM8wxtzRVdDcot+crlPHxBoRshYG/hHsa3NRqsUUN4
	3suwTrJSS2dSgAqzFKfncT7lw1APH4DAh6r6zTX+QSi9P2VYddaqI3I7KOxyqU+asB+iU1l2CL0Ce
	cyzJQkEKvATsCyXUCcJXHb4nH9lDAMXGR0EM5JtZcObL0HpuQeNt5x+6DuQYOrriXaAjF2hp5v2GL
	DMRfm211scm6TL2t5YSatWwdNUBagNaafH79e9oxw/L5balkOosjuFw9eIXxoGr/KzcDL4MlWnqE/
	XwWtPWoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhiG-0000000G6fE-3Asb;
	Thu, 10 Dec 2026 17:13:48 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhiE-0000000G6dz-05d5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:13:47 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so488105e9.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796922824; x=1797527624; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=fkgfawVgfd/yRmY/lIEKnG8ckwUhtb0EvEA7JUTKQT2om9FXtc5LeQaj+s9U/RTi6D
         CKfXwMYNYoTzsdsoqhSHl8/dlmtKd299QR6eM18zbaxeUoIR2vzSDkF2vUs7kEw9FxMX
         BlARR9qDFumwNw+7B3cykl+FTlQmwASW5PAIrl8raNLkp6GtveH+stWDg/61ZmAkUD3/
         UUX9Rj+inoCEMevJenL/HDVdDEBrKqX59BIC1tK+nHk9kOAClTY2wtWhOKycKqm5Nlbn
         FqbQ8lPojvmqfCaMigD+yeWCEX0jj07XOpyDRqnJkQgCErwaNU/vbAL7kMPzAg6/smV8
         9l1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796922824; x=1797527624;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mGNKp41dLoQarYRFAgBYgP2W3X2bmSV52t4s/K3ryPI=;
        b=ICgAom+lsvVjxtWmVt0l1VcyhhurYIUBLYH00Kodjqq4didsE6lh8/xdkXw1g9mFTM
         CNQz6i9tR57Ymqx7C19ukTpRMXctY79FJE1hYb2rCw6VlWmSZOKoRZsknwlPa/4q8tVM
         5Vc62UVXL0dLJkYl72bjmTJLNInZCbGfNMVDb9Q7XP73Osxw0U5fvvM6O5bQFVYz8oT8
         5tu6PsQklPVqPDXy44WLMoe4KCOOJNbYX/xHzwzYZA/jCz+5z8Cc9fmPJiK9nmziS7jq
         LU/MP79k7jVdw0BdHi/5/O2v2kSoEYP1HW7ScjnMt2KwI6nWDS6K0BnqPsEi+bXhiyp9
         pQzQ==
X-Forwarded-Encrypted: i=1; AL+hErFoyUKBLp2TdpzlL3voXA2SjxxwgwtwK+KV/TZ4E2lYTQhYQOxzH9tf0kUap0LrA49Sie1AdazJy3Z0n2ggCQFk@lists.infradead.org
X-Gm-Message-State: APuU4Z+9mcHbdjB0Jop19vuqRUToBHAfFPUbnSi2WV/Jfw+/XhQSqhsR
	IHisPMMCDD7jSUY/MRK2GAXatwvKV+lD1mPBUQeL5/O7vvPNeiGuyCgb+0G3Rwq067E=
X-Gm-Gg: AZFdTZcj5a+Xhv4eJXt3FugVDDyIUEgcr0GRYxXlaec0mcwHUoqoC+9H8zXtiN5s+0M
	v5KSY3xSbCJJZEGOd8IgH4A+e10j5FqDrX40hLQWUd3GLMNqYMPb24L9eOIHJdU/UQGOyJKOKkI
	mabJqimHZ8X56eZiBFrOGLrJYfJJJzfRnxWajlI3a5hVlux+9hdbyC6GUqZjwbOZuab4qQZmJMQ
	piB4nCN6ZhT197K4xrikGC4ANoO9cjvFrxK83jjpKy2HGkuKXAoYhqfor40N0TlnQiMEalhBqQV
	ovxnZvXD+RNMNsjw5yTqxWRe0HDWAxVaAjQIfa4GiHXHbCaH7/0Z1J9ogxpdO1c40CT9sLn33Rj
	A5oSatFWKGMa06cwAacPc+dF3kdlcLP7OfIONWcRZ21DnXOwcvKq5EDlRUjdZzA6gJfsMXZP2g+
	E1UxqIw7fv94zuVgT2l+/88u0AqgY/vNAAjEUxmS7Qjgqqm83hnfwIpC2QKq3WeBuJ4/OyoB7AN
	6HqMtcT177va50XYDPVcy09qE0rx/MLNVzgkROe2YIFZDNeZbEWZt9JLeiqCwrVRkBE/dtJ4fks
	ksfl81qY7ZHHFbns5+lP4TAT+vpD
X-Received: by 2002:a05:600c:8901:b0:4bc:25bd:de36 with SMTP id 5b1f17b1804b1-4bc25bddff7mr8802565e9.23.1796922824007;
        Thu, 10 Dec 2026 09:13:44 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm3345728f8f.38.2026.12.10.09.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:13:43 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:17:47 +0100
To: Andrea della Porta <andrea.porta@suse.com>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 27/28] ARM: dts: broadcom: Set the DMA flags of the
 HDMI audio channel on BCM283x
Message-ID: <axreuxCV17YU4GcL@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-28-andrea.porta@suse.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127122236.4976-28-andrea.porta@suse.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_091346_087278_376C12CB 
X-CRM114-Status: GOOD (  20.78  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 13:22 Fri 27 Nov     , Andrea della Porta wrote:
> The upper bits of the DMA specifier of the BCM2835 DMA controller carry
> per-channel flags, which nothing uses in the upstream device trees so
> far.
> 
> Request wide (128-bit) source reads and skip waiting for the AXI write
> responses on the HDMI audio channel of BCM283x, as done for years by the
> downstream Raspberry Pi device trees. This reduces the bus traffic
> needed to feed the MAI FIFO.
> 
> BCM2711 is left alone: the downstream device trees route its HDMI audio
> through the 40-bit channels, so there is no established set of flags for
> its legacy channels.
> 
> Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> ---
>  arch/arm/boot/dts/broadcom/bcm2835-common.dtsi | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> index 39eea8ce1058..77c7c13014d2 100644
> --- a/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm2835-common.dtsi
> @@ -4,6 +4,8 @@
>   * bcm2835, bcm2836 and bcm2837 implementations.
>   */
>  
> +#include <dt-bindings/dma/brcm,bcm2835-dma.h>
> +
>  / {
>  	interrupt-parent = <&intc>;
>  
> @@ -130,7 +132,8 @@ hdmi: hdmi@7e902000 {
>  			clocks = <&clocks BCM2835_PLLH_PIX>,
>  				 <&clocks BCM2835_CLOCK_HSM>;
>  			clock-names = "pixel", "hdmi";
> -			dmas = <&dma 17>;
> +			dmas = <&dma (17 | BCM2835_DMA_FLAG_NO_WAIT_RESP |
> +				      BCM2835_DMA_FLAG_WIDE_SOURCE)>;

Please wait to accept this patch, ongoing discussion here:
https://lore.kernel.org/linux-arm-kernel/axqVdCya06yQCp6s@apocalypse/

Thanks,
Andrea

>  			dma-names = "audio-rx";
>  			status = "disabled";
>  		};
> -- 
> 2.51.0
> 

