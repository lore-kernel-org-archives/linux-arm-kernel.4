Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9CAB606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 09:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=txtEwzpA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ueu+PYxP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=; b=txtEwzpAToABAeD6x1mJwNbEV+
	MWE9mAz8Ej2tcREgXXxwf17o20eaGKBkwHwtXeBaLhZYH8OqlFOaA5etqLDFXkb9CB5wfzck2FrKg
	6lbGF7AZK0VsdZT+dPockJclg2eIOYmdCg/lasw/vLjrFIGzrnsx1BHGGNllTYVon1ct/x31vLOof
	YpEqrz4iudBC8+W3MQZcyojaKenFjq5CQ4rV9qZyRYPUbnLF6xEvdxpeN9nGMXqhWg8Yh08s6pf8T
	8lkPfLWyaAUz2cEJ8Xez8aWqkykllLXayn7Tuo6ubF8VBwocD24PEPzI6VSlVlLoytHDlCp2z5aus
	ZmjdaKlA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarOH-00000008bdj-3oR0;
	Tue, 08 Dec 2026 09:21:41 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xarOE-00000008bck-3br1
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 09:21:40 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so356008f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 01:21:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721694; x=1797326494; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=ueu+PYxPe+C4YJvg00NL4lUO8C6n0COAD3VYE4fNgCrGJ7Jwl/RyjcQ+SN17dLpaKh
         yJa0A5OdYeDUC6E+qgTcHEvUAtBlPRqRw8Yd564qMpV/76didAyr5jj9s/0+aShFwn42
         lXLXDdw7NvEj07cmRmBsLkLU2agQ30FqHnfx5jnn+58SpD+BQwEH8V0IQHnoVfdpWExP
         /WmPr5gJVo/JDrZpuwedtOfWGdeVCxsu6M7KuEJPTXC50f2W6V6ebSdenKhrZre3v1sU
         if0K/n4sn4cGk4bAB8L8FWW4LkkRLqFY/jy3RBwCkKa3Omb3AAKfG3t06nK8cdX2FXAd
         EG6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721694; x=1797326494;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=H+N9Dty+4MBgotgIUYrJn13Oi4td+B4TN3UNcfH3mKE=;
        b=AdWzjE/3TlriVt4mdeuf8vMMjX0QUwVB/g7PUG6g4PUNNfTLjRpGvtXAIfxZb7TNXj
         KaPZTKKMqaHLu9ERLC94wJQ0hqd/uDEvtqy4B4i6GAoCLaPPXluBi3frUwBkLIjSTEOJ
         5ObPnBzy608M17qpuWk0szM0ttiasQpw5JupGDbVk0SfNYReXvqhrzLgo99BAnt483OB
         50kLGRZkMUDHrfbJS4W/tqJZRV1o+l8AkJ82LOdxcg+t0pfESHIEjb7D35lqMPUWRkaE
         G5wtELbyt+u/E0OhLZff6K1UgaKmQxC50ZxtTFq1CIhT/2hvnZtNLku9ij1FkbmDfpXW
         DRzg==
X-Forwarded-Encrypted: i=1; AL+hErFswBSHWou7d1mNZ0BuMnkqBGipQ+gT2stU/Klr30P2m6cx5JFh6BgUxzI3O6mkitXxKdSTMVkYM0A7h1EFouNR@lists.infradead.org
X-Gm-Message-State: AB4q+uHvrV64aVhwwM2htzcSx6r/wPxZIZjSPDpa9MFAMymwfzxTdrHY
	V/TIAaNVUlXoiHJX++fvQEyLwpWchHue/CkqLlnpJ8COAcre7Q02xzCrExiPxjktRBD9yyeJ
X-Gm-Gg: AZFdTZcE3/x3m3G15Z+QRyxaE1bSSTMRXzKDlR88TXmI5YmckMzXTMU43eSQ1AK2BVF
	AfLjvXa431DgmjO+1yxIrOGS7OG+bf3h+w5FlAUJNEdrMYBdjMXFe//QKoIK8hYQuWbQH7HHfDj
	d7Du51kcVNIqRe2W/oJ1njMr2cr/ZgUd42hWjcCz4Qp8alY6GaI5bP9QrFJfe5aXXbnCI863kwu
	zVAD1nlq/T+dgvfS8cBs4Zl93B+6akulxmInCCK8CzdZYe0xngvranSwfxn/j15azjHlpRDZLN9
	SAsUOeFef8hWbTc1L3tW46s++ccSVtdTXa1CShBCiwv2B7wBz92fQye8tZA+sACgeRq4wZhKN2m
	4i2o5H7BEjs+Gqd16I9EpViWjOPIe9F32AHSYd5ufbs1CDCEDGNs9Iy9gceZXfLSTVeAdc3tNOB
	ekzsVh3TqrGGYU5Svd96gFkfveRZM0Kn22iEO0z65imI7HJYNssgmoRdBr4KFJz3G8/kHyJqeoa
	OZe8HhygqNrauV03FwjtRNUm+FV5vUiEw3ui8n6t8lPoA+8KXWJW9gvylH8bYMf1sbAhMsp06Eo
	fWr+9BVFzicUmAZWYw==
X-Received: by 2002:adf:e011:0:10b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4d1e909a82fmr18527853f8f.23.1796721694328;
        Tue, 08 Dec 2026 01:21:34 -0800 (PST)
Received: from owl5 ([192.44.12.31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm29935761f8f.27.2026.12.08.01.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:21:33 -0800 (PST)
Date: Tue, 8 Dec 2026 10:21:31 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: Frank Li <Frank.li@oss.nxp.com>, Eric Nelson <eric@nelint.com>,
	Frank.Li@nxp.com, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: imx6qdl-sabrelite: Remove undocumented
 'gp-gpios'
Message-ID: <axfMG-xfzK9O_ePQ@owl5>
References: <20261207193010.158276-1-festevam@gmail.com>
 <axcRKv8CICV28Zgz@SMW015318>
 <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAOMZO5Bk1+kgr3Kfn=oeJMHC=QqLYRqvL9vq0yX0LLMd+zSBxg@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_012138_930208_599913A3 
X-CRM114-Status: GOOD (  26.00  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frank & Fabio,

On Mon, Dec 07, 2026 at 05:35:26PM -0300, Fabio Estevam wrote:
> Hi Frank,
> 
> On Mon, Dec 7, 2026 at 5:04 PM Frank Li <Frank.li@oss.nxp.com> wrote:
> >
> > On Mon, Dec 07, 2026 at 04:30:10PM -0300, Fabio Estevam wrote:
> > > The 'gp-gpios' property is not document in ovti,ov5642.yaml.
> > >
> > > Remove it to avoid the following dt-schema warning:
> > >
> > > 'gp-gpios' does not match any of the regexes: '^pinctrl-[0-9]+$'
> > >
> > > Signed-off-by: Fabio Estevam <festevam@gmail.com>
> > > ---
> > >  arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi | 1 -
> > >  1 file changed, 1 deletion(-)
> > >
> > > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > index 308db8af7371..a94428e3c25f 100644
> > > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-sabrelite.dtsi
> > > @@ -366,7 +366,6 @@ ov5642: camera@42 {
> > >               reg = <0x42>;
> > >               reset-gpios = <&gpio1 8 GPIO_ACTIVE_LOW>;
> > >               powerdown-gpios = <&gpio1 6 GPIO_ACTIVE_HIGH>;
> > > -             gp-gpios = <&gpio1 16 GPIO_ACTIVE_HIGH>;
> >
> > Actaully, I want to remove it long time ago. But I am not sure that
> > gpio1 16 control what. GPIO1_16 connect to PIN33 of J5. But I have not
> > found camera module's schemetic.

The camera module was a KLT JAL-OV5642 V2.0 module, with a daugher board
adapting from J5 to the KLT connector. That J5-33 is actually going to
pin1 of the module.

According to the module pinout, this is the strobe signal, which is why
it can be removed as neither the driver nor the firmware support it.

> > according to datasheet of ov5642
> >
> > F9 GPIO0 I/O GPIO port 0 / AFC port 0
> > F10 GPIO1 I/O GPIO port 1 / AFC port 1
> >
> > Most likely connect to F9.
> >
> > So I think it'd better fix binding to allow control F9/F10, even through
> > driver have not used yet.
> 
> I'm adding Eric and Gary in case they could help clarify how GPIO1_16
> is connected to the OV5642.

Acked-by: Gary Bisson <bisson.gary@gmail.com>

Regards,
Gary

