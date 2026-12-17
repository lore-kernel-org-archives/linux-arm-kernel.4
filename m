Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEBB606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 00:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vdru2+cx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b90PCI3n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From
	:Subject:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=; b=vdru2+cx8QA4sZp/LJFTgiDtDm
	wqH5jxJX2Ydjp5MX7K0/cwKSeMjSYWUoG3+mKPeSNtbvWd4JZXQ/iwTGvOOWiiFzX6HXd3TuQM5Yh
	ZcGkY9ECeziEfZV9v3psOgtDHH9TC0WeZNkXpcE2+v/kb/HzT/RaqdNTZT07lg47VUx8NArjCF/BJ
	PWCp76dj8aJ+2mD4Gtb+ZguAq0vIz4LBbE2XyvxvaJE16J9aSKwY+TshiuMuEIqmrot/rzYmaHbTs
	Ild7p5AxApeSQbtIJRrk8oKJOCSe0bwy9tByqpSlC8xMeZJ1+0hQ2BiEYHjYEmTFwexv49sCrDXgH
	7GjNVk7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzDx-0000000FPBQ-2qxm;
	Thu, 17 Dec 2026 00:19:57 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzDu-0000000FPAP-3oVw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 00:19:56 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso97485f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=lists.infradead.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=b90PCI3nVGyADOjOfLjFSdQjFVTX5Bx7bsy1aZbjphV/0qVElkEmXMhEdFKUZqXNBt
         2unkRs/pIK7B8oz6D2eo1Na3QPAgZFOFcC2dwoVfAVvHuucOlZx1tveCN+LlzhVBu4Je
         hmm90cDrO7LOkjljFGYJll0AyKa43a9x0Tim6XkBbT1Nr9tO3vSfjaC8sMhpdtRmkOHA
         uiw+qccBTDgdO2a6aSLlrfIlU2i5eKhoPDuMjAl22xCT4uX6B3wRHY+Uyuwdpc8coykI
         y0qJr1hcaIXXgrfBnaprAT2j5QH7MrJQLHbD4sjN7mx2LrA+g7H8fZpwI0k+MhrliUQE
         RVGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=Voh5zBqXv7CBjFRcShmUHOsORi48zeOvpSOOaV0tjowouTVuNiWelPDXC1d6ID1Hw2
         juNspt7kL5a9u2p0lK0vvIo+M7fs7wkNFuDJp4yCnalySLqx5kJNdsZT+6UIRsoZmNXt
         pXHyBJaXWna/KzJqdCPCd6RxKOXwi0OehoqqGF41g4pxbP0PNhrku5EOhwIt838g3OX6
         VCpR4rPZ7hnTvT3vizec0YPu5NtJ9XfmrDnBh4hpAh73zfvCM7KOQ2rd77uXfL8ALfyp
         0D8LuOtLCWD6qINJziXX9spD10oNZhX6U6bX76MRPtfoegbeS5QABKNF2K/jXuMWrbBe
         bHpQ==
X-Forwarded-Encrypted: i=1; AL+hErGOndYzEzn10Cmf2fVcEpC8CUiIUc1Dwk3WxPXhawvF//WoJUNKDLbMOC161T6resoIw7+tozSiBZDug9CqXF/S@lists.infradead.org
X-Gm-Message-State: AB4q+uGqKx6eAy5ifxun4JKDoiZl5ga7ko8q5kV5BZ+5nRHVSKG77N0E
	6aKxpmFXV2NfZuI/q8BGa/YBJZmMPja2dyZfiDU7ODqGNO+xNjoxZH4q
X-Gm-Gg: AZFdTZchg+fTc38qhzacnQRe1g1vakuOkEfLOFix8vCT2vojrfncA2x+bIhSM+2XuUm
	2TGRgqE7i4EV/4BUwYJrgN0R8o2bk79lRcdNAdhjcLeDsYqyLHW90qK8N1LyrL18adQT5XU62yO
	GElcdTiGqxzOlozdhZdRrwFqZCYa9OVN2AGmcmyY7PfdQ83idZGtlxjm535ckNugxb7Zs+zxqI0
	bEfl+t9qeELO8xtuatvlOuzgN4pvqWXOkcYOpsJtSAof4cmrUHSMzDJSzvcCEYRtUS2o3oZuSm5
	BiFSKUdueVFZ1xAQqNN4AESjQxVJZP5NlEugtGLgnDVRN1tvOTm/ZRcF2SMBbZB8d1RNfo/RnIG
	hPH8+Lde6j3lOJmjfRtmwOpY/K6pdnG0yXmmioHPtWL6zUhSlZrzLSZVGlWstjNJT6rm8DyrfWd
	Aka1KXXQLUiBnj3+OBvknfI4UFSwmp8+zXvMGwTv+DVsWXxF/y/cDhHpfgApsjSXcWh/ZiKOlT+
	gTwE0MgN0+iqSjL6+2D2vQ8LuW98xK26vhwDFA5hrR6Gpop1Z7sUWXSEo5TXQP59PxCzPH7MrHg
	G0E/kjnqsSxml66cewlilXd5aqPcRg4EYpS6pxPuEl5f/VliN4Jw/k367z3Lb7ZZhe4FN+XLFJ7
	qVyQ/pHDm90HUqK/Rg+dx2DUjNKY49CLApjP0qPrPXH+xS6X25Q==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161954_968866_31218CC7 
X-CRM114-Status: GOOD (  18.09  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!

