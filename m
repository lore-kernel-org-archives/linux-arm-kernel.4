Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48C5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 25 Dec 2026 08:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SzphtKq2;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=kPaRN7Ap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6G7PJUdyLa3xtEHEp/xfsj9KEWLNY8sBIpJmlvFV92U=; b=SzphtKq2fSa9/r
	FuWR5u59G2AcIbg2krOD35QgqMwuaHTwX9xDg992EaUMMuHCL+tyfyUnvCJ9MGh+vbn8M2wxM5fMC
	1VAMaCmgD3ZuLp43wU/HIYjhMKiRooyOIFqvDvwK4ndJrLH+gp3eN4D11thx9X8m/phWIlyOFWY9O
	dFYvJEl+cxHfW9Ww3Ci2UJekVsSmipRCXpkGyJVEhFfDkCEfhFfC5izu0b/Guwk5c9nwcN3QdX1Z+
	HtFq9nTh0hZ9fdovCxGqGyDx8IJPHBmtAtgkF1cmjoa/8CFl3awItXcobmWczjq2wd9jD54zLfqrk
	/E9vLydFyOw7B5n0gX8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh18Y-0000000G9pu-3B8b;
	Fri, 25 Dec 2026 08:58:54 +0000
Received: from out203-205-221-233.mail.qq.com ([203.205.221.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh18V-0000000G9p2-1r1S;
	Fri, 25 Dec 2026 08:58:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798189122;
	bh=6G7PJUdyLa3xtEHEp/xfsj9KEWLNY8sBIpJmlvFV92U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kPaRN7ApRGeQfbcFsTsx1ah3G8z36bqmNVDbARZMp07nAySuL7WGpSFmmY8q6ohZt
	 2n5K1W2XTeEXtiExYs0mON2IZZA3nt0P6oqNZK1ePN6L+aJMyufAyAmCSgXX8UjRz4
	 PtgdveyQG/2UTiIOKn7c0MMugU6RU/GGCYooGcH8=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id EA83EA7F; Fri, 25 Dec 2026 16:58:40 +0800
X-QQ-mid: xmsmtpt1798189120tng362s9o
Message-ID: <tencent_8947A8C2DDB05D9D71F3492E205903624808@qq.com>
X-QQ-XMAILINFO: MMwjR1C73eIs7Cej2W7RhRK+EMnZjNRm/MxRboSetFN49umai7KrpLkEvRMCYb
	 FS17v6XdmdvJN/BtbPuiYA283NWiluxafF/n7uKpqWlW7e+FfrxkpQJEC6XD/cDKElF8IT+zzc9o
	 BQHfOCDQUVJe4xQDMpClbhELE57T/YfQ1YwQfMUlpRwWc22jvNRiYkD16+MlHtgfZ9hMleNZRMHV
	 D1T3hSjbGXdj171sCbov2/s405nCSKxYjDbpNfek7m1dlEh3Zx9tGP8bItfQoU5hAq0vnThaaT9e
	 /slPHbeQkqq46PPBT8Gz2l86zJHY7Hh8+F38mCOL9sjqMJI1FIu0P1/uvGMVzHNuFN431gkZ/vAe
	 DYrlRbPRsGM/W4smlldYhQosny7mL4gmuYRLUAWHLLT+17Fe/hkcEEWiZDASHlVCwd7e7nyGqgJK
	 FwEHm0Ee0l7IhnjjI/6n7KL5uO2oM2/UbYNv5tzp1IjPIn3zx/FSLRFpfSnCQIsauVPckeHlA6ng
	 LVFS8YbR7dSW9NQYiaqSbZoLWwI4pXsUNXMimgVXCXAmdnWNdjpGMld8zfQFmyZbs0D5ZpHumaJR
	 bevEQTZLEAWKijDs1BxHji4zHwCoM2vhk+Fhomj5KCcDK5rG54Cc1etxAqNeTmDsJUMQ9V3j71Kz
	 X/fqclT6a2gPUVyoV2rix5ObTXG7ApJ5Dg8R1EETGdtu9U66iW4FhgMdJZuxs9NkFco10YOc6T0B
	 FZrHbT/oDec43PWjcqqAs9E2NLroA5HbGE89iboYO3T+rLc4LkRfrowdZNq6j2qq9RxJHUGivBjJ
	 OPcdVjs4stQS1FijdRPr4uO9Rj3G2UCxpFoyTk78ZhLJeY2gv+3yKp5iaEgvuRv+UKrpyYfwExrL
	 MoKqwOQqlAd9mlydwZ2bqGNQcHELUxKeNQ25wsBD4JQBp7o6CDO/6BhzV/9SR71WL4qsF+K0IEBv
	 XOvVEftjCi3Go4Jyq6C2eEY4DiNXsAkrfKfA4oNVIYkhWFVHhoa/KVtJWUCXkhQaU7qsc1zCGAOo
	 GXlyomSt4FvcY/9lIunfhzX8nJrURJTqPGTNeB+u+ImxzVsetyeYXmafzTYqzFIF1I3jWZZQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-OQ-MSGID: <0fa2286b51c2740b57332a6ea3fa624a@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] dt-bindings: soc: rockchip: grf: Add USB mass storage reboot mode
Date: Fri, 25 Dec 2026 16:58:39 +0800
In-Reply-To: <179818817042.33409.33747274689612406.b4-reply@b4>
References: <20261225-b4-rk3588-reboot-mode-v2-0-0135b767204d@vip.qq.com>
 <20261225-b4-rk3588-reboot-mode-v2-2-0135b767204d@vip.qq.com>
 <179818817042.33409.33747274689612406.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_005851_807187_E2154D26 
X-CRM114-Status: GOOD (  10.53  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 09:42:50AM +0100, Krzysztof Kozlowski wrote:
> No, ABI is not fixed. Whatever bindings U-Boot contributors wanted, they
> HAD TO consult it with Linux first if they want that to be ABI for
> Linux.
>
> rock-chips adding some random ABI bypassing Linux is therefore not an
> ABI for us. Even if it was added in 2016.
>
> You never responded to comments, so I need to keep repeating myself.
>
> I will not repeat more, just NAK.

Hi Krzysztof,

Apologies for sending v2 without first replying on the v1 thread to
discuss your comment.

Understood regarding the DT bindings ABI policy; I will drop patch 2/3
(BOOT_UMS / mode-ums) from this series. Before sending v3, do patch 1/3
(rockchip,rk3588-pmu0-grf) and patch 3/3 (rk3588-base.dtsi pmu0_grf with
only the existing standard reboot-mode properties) look okay to you and
Heiko?

Best regards,
Ruiqi


