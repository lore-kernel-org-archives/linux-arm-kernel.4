Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2136A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Azxe8U9q;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geroZ+1Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=; b=Azxe8U9qGdtVx0
	1WBrMtE42QauTH3+UARbo0EytqagiWtlAmZS0aIjqDwReZNduSVra6rs2GwzbR1bK5Cp07OU4zQMo
	ehAFD0E4G5qW4CajsUE7go6cTFN4QdCyMsinsOEqeye7oWW/9I9vg7itRnEOZ5/nhsUf1PxQSeUPC
	k3hxz+24pcRNqW2gfUB2QUHnmGs0gsrKBCe/tOCBaCUTyMt/TOXeZgqTyoeHwNB+CFMGfQYrY7DMy
	deDdOVtsmLvBtSKkDh8J3Xni/0oOEPFdx20cQDG2Ud4wIu6aKL0N+DX/1I+1GcXEf6ZoYNW8T7XGA
	AaWZTKkVa6HtWwPmxZpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoN0-00000002ckB-3qTh;
	Sun, 29 Nov 2026 23:31:46 +0000
Received: from mail-pg1-x531.google.com ([2607:f8b0:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoLK-00000002cc4-1Q5r
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:30:17 +0000
Received: by mail-pg1-x531.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso3695733a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:30:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795995001; cv=none;
        d=google.com; s=arc-20260327;
        b=gFQ89BrJB0XovJs8Guxx9NwSBwmdrz0q976vnVpxT+k774ms3JO1/tcFb2heF4GCJD
         QE4gJxCuOR2tBKjfs/D/tE3+Q4cba/ACpfSdhd+p2tVBGE52+7iRIK4alIgJgCTrDVFy
         AZcnenHgbHvlhPWOAqjV2l9hPNdvOKoRlv0YI0oKqvOfs2M9BpPHGuU+AuWO5jrmty+Z
         OqLz6PILqcemgNWekh8YlgLpzJ1eefTQ0jB7VNgd2fuVwwpCmhOZj8Pd3YHf/GXZcpni
         CO2VK0sb21Fc0aE5T89J6hQqF7dvZ1Vo07bG+NjLhvaQynTSs21yKKDxLRgAEBQhLLEV
         3lig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        fh=zu2ly2qm9rLgGh/GRWRHOWyowIXPWvRw+gzjRdasRPg=;
        b=hvdgnFCMOKaQOJi3Ys5h6lUbPvIFfvryBFzbUISSPg7wL5SPj8lQasYVJRFeOH4EyX
         +q6+6NBgigncEZHpNOFqFqwWnRELrjnLLGcMobAMq6LJCFQwhaZF2f3qN6dqKcdbvuTL
         1viUTQoIRMltInebjGxxRsl+V4JeRYw3RwaACOHXnF0oB8AMPjpLRY+HDQHawXe/r8vZ
         JFn/lAoiMgp2kPOxpEUcDFtuJeMOh8mAK2nDgIBziIwYkDGXgOC3BRekcHCwxBLRisNG
         +nGLvKIcfZbll/VognyEjVEhVVqpLS6Y/+HqxFMbzBO22diJ/RiRS8SIXsCaIgkBa2LM
         SPow==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995001; x=1796599801; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=geroZ+1QBWBxDUegQFIRLv7ygWQoH/4s8w5SONG/TxCDxn0Zyf9/xtl2kba989WsOi
         ebUbshMN9BQe2DOTZ8CRzxlVJBSObo6VrUAONP5cKYYgdX+rJfE3+bpJHViPcm9mRViF
         1zEUSJ07TVIX24qt8MiUOvF1gq/2DQtLV5+qAcgSu6lJ9qmvsnkCvu+DxpXal+Vyt0zZ
         P+IpbZfb7cyl1KxKivGJyHCARzRZC9zpauhQCc2yB3rnDT9mTaH0xunRoFI3KfBxwire
         48N71v8Hq9YWtA7gHdweJA7Vl2JFMtX6YIxT8X2qgMbsmBW6l4Y5d3rpCF0NDpuWI+B8
         0v4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995001; x=1796599801;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkQ/w8bDc427BFy4Cqsq1Zn0v7yjG7r2sHfHcBhCjJM=;
        b=HerioOD+FlV+a4v4bT1CRGwJ/kBAIbiKY9TLnYvGZXWM01SURQWLf6BviiWeaR9DWX
         YzEE/YsBx2FRaDkIpyKnoWIvbgLF1HTIFR7+CjPiohI+oVm3w1zu4NdLaOx5M0IflQ5e
         GJSnD5AdoRZ3t1Gnv51XOcXSSDuE0U09q194JOAdui86tDbzEvZT4sqwxI9V7nTy0xjX
         xjutVG5iBaPHANYzh5p4Pf5XdDWZ0sCMRl7fkaraZ/4cGLiw7XYYUFb14QmIZWLtp2ei
         BMIPWpmO/QeO9jMki3kwSze/BeCkY2lDqYdujrvd9t78XdSfupvvJldMSqVIraAEn03g
         F9GQ==
X-Forwarded-Encrypted: i=1; AL+hErFycdAjWTLfafw4pgFetepP6vswBrrlhTY2GCsvYgtVcLsyFHdsgm4CZWWNZ0fpZPAUHnQ0XIY3J1U41O8vTqCo@lists.infradead.org
X-Gm-Message-State: APuU4Z/tyYkc+fIk9/0tshgPdnLjGZgEB+t2WT+cVfLCWmhCzaJ8Gmib
	2GNIlL7t1B+vE7cqKv3dT3luQLHWRxvMewXLf5cIehHcaRBxjjUg3CthTxTIWysQG9G8wwP4m0Y
	j6HvAMEeptsQu6wY6C+y2ePfwI0JUw1g=
X-Gm-Gg: AZFdTZeubJoanBeQr83Xz5k9mkHhN7xsjAOs0iX7GkDQQFXKO+tvttAlYoP2htrrHRI
	qM5+Rxy+EEIFHlWSgN7SSUt9ZYPS39IOaJ/gDuq0ShOuU5KRIoPWd36ahJfrJqPOfc9aXD79lyd
	OmVXFzUjXkdarXOnwNcoflmXImr3BmsttfvgiitGNT+m1DnojEAppNxzKXcGLsRyljoDDiUY0VY
	0LmlpDOyZMuExGNkqNHehPowKobyV3XlIHiiBal4mG8eUqdwqYsKNFwQgqnvVURRymT+MKs14Ii
	F4U6qpvVfb8oS9gIpuA9pfd/vrBNpdppTw321UMNiA6VWNBQy1sMuTN2I1g8mICqP7H2d4vX6jv
	pgfp6la7fuPQpNDY/+HEL9XuYS50mHj7Q9KHDEfi//RLS+nRXKNAE
X-Received: by 2002:a17:90b:3148:b0:3b4:9a2:9a45 with SMTP id
 98e67ed59e1d1-3b41c92eb40mr33738585a91.45.1795995001266; Sun, 29 Nov 2026
 15:30:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124215048.42074-1-pmazzini@gmail.com> <20261124215048.42074-4-pmazzini@gmail.com>
 <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
In-Reply-To: <1eb33e7a-38ba-43c1-bf8d-477d75071e7a@arm.com>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Sun, 29 Nov 2026 23:29:06 +0000
X-Gm-Features: Aa3M54pi1yg-loozNxx8ThrV-hhdP2rvoQcAu6qc60Mg9aWbfdqQZjPkvGPYZyc
Message-ID: <CAAxh=jvRgZMXVNQXiYU7QtcwFKn5=KcnU6W0wgM1B1n39OHt5Q@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/3] arm64: dts: allwinner: a523: drop the PA
 GPIO interrupt
To: Andre Przywara <andre.przywara@arm.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_153003_194932_E2C2C94D 
X-CRM114-Status: GOOD (  20.63  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 17:11, Andre Przywara wrote:
> I think that deserves a fixes tag.

Fixes: 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add missing GPIO interru=
pt")

Thanks,
Pablo

On Fri, Nov 27, 2026 at 5:11=E2=80=AFPM Andre Przywara <andre.przywara@arm.=
com> wrote:
>
> Hi,
>
> On 11/24/26 22:50, Pablo Mazzini wrote:
> > The PA IRQ bank is not implemented, and the driver now numbers the IRQ
> > banks from PB. Drop its interrupt.
>
> "the driver" probably refers to the Linux driver, but DTs live in a
> different world, and are independent from any driver implementations, so
> this is not a good argument.
> The real reason is that the binding changed, to only count implemented
> banks, even though this is not explicitly stated there.
>
> > This reverts commit 6b81aa0c8a4f ("arm64: dts: allwinner: a523: Add
> > missing GPIO interrupt").
>
> I think that deserves a fixes tag. Backports are somewhat questionable
> for DT patches, but it helps for U-Boot, which would import tagged DT
> changes only.
>
> > Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
>
> The change itself is fine:
>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
>
> Cheers,
> Andre
>
> > ---
> >   arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi | 3 +--
> >   1 file changed, 1 insertion(+), 2 deletions(-)
> >
> > diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm6=
4/boot/dts/allwinner/sun55i-a523.dtsi
> > index 85ef492ffeae..fc4d714a96ea 100644
> > --- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > +++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
> > @@ -129,8 +129,7 @@ gpu: gpu@1800000 {
> >               pio: pinctrl@2000000 {
> >                       compatible =3D "allwinner,sun55i-a523-pinctrl";
> >                       reg =3D <0x2000000 0x800>;
> > -                     interrupts =3D <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
> > -                                  <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> > +                     interrupts =3D <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
> >                                    <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
>

