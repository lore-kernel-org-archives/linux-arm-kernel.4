Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7077D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 19:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTOE7VO3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRE6XBZn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=; b=yTOE7VO3lB83ZA
	M5QOkNLmsW143zGcTuTisbVwMx/RTkvslacu693HqLtmvfyZtC0fbQIOPFV9K9obJuRVN8Rs+7kgt
	fbVlOPxhzsIGDB3lgjHAwfZBvqwqEI9/heEGabeSJEDb3D+U2Uv/1kORSrjCfxktUje/WBysqQBLY
	nNVpNFNBwA56XGc/UZG/vN0r8c3NfKTI2q7ZZArNYkGabp9HwBNq8ilHjtAmWnXkYpjBRzFBsHDwf
	YI4AzTHee8EVU+pvRCbuMiolKYGrz1rUZYJwh1jl7/hYkHwg/ZRmFmdGJZSISrXrZeYrQ/Ecw9PZh
	UpOYyOp1HIpmW7ZEPrZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgo3Z-0000000Fdqb-0aSD;
	Thu, 24 Dec 2026 19:00:53 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgo3X-0000000FdqF-0WtE
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 19:00:52 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so3388585a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 11:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798138849; cv=none;
        d=google.com; s=arc-20260327;
        b=H41+FM397UF4R2kEi3OmwtAjK6tVPH5T7l3R+gQg/5SIQVxwJwR/VDaSGOyBndJp/g
         +Fs/jhSvOdbxTJFrpRjF2mbaFHkHMaVQahGdOhXABnHd7wjZfJiaifCCfn38z4ViNkGI
         Jjk4YdXYsG9bv2+mdwy4gSbkoJvR0v78qbpXBMV0XDPat10S7Ike7omCAYi8FLLVAgd7
         Mmj4MZVg2+MQuCtOchgRaNOilcxJGtR9wZD9P0QXnXC5AB8vlIcwu4A1CCAQUic5BGNa
         OL7yJC2d30KePnc41+RtdR5eww7uV5jVj6+M7OzIqzLyugDofoLjpTB4RiWiQGPYfvQu
         oTiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        fh=k9mNjBJNpVlNcTvAP0p/tE7CxZD1T/dRRiBr8YpTDOM=;
        b=DG0uYISH0xz7NQDNofOKxrr+C4pyw5dZrBNgnoYDeuC7YAcoFmE3NMfYGVXt6XILL6
         Vfis2kUGlL39y/gZ1P4ooAxsp63H2K8KZqCIcChbeOdykMZNuG2sEs4AjNdbLzLsuCkN
         VvmYyOtbX2icXCla+00BW+xgWhhIilRh+GfKTUDdg/dxHDUO7DjGI//Zj4mvIKOwdNYL
         nwzUTA2AC4sCJ/lG1rk0ew8LiFQcKtnZ8P+/ewnO7HgJctqOG+7/3c9L16kbVRe1WN4b
         balJ8d02P5ZUPbah6ybIeaiWWu6r0izQH5ofqLEkF6Uui22Ju/vFtrxtbOO6FpCwc6yk
         js8Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138849; x=1798743649; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=yRE6XBZnWVYC+L/U+P7BljA5JGiHqels3UK3NED7zd2OJfmopePu9535L2OFBU4Yi2
         tBVrTrX/Z/cIjI4YL/nEb4+JtctWyhoxDMP3nhGGYjWtDtzZRDUMqQ8j/CRyZ+kXQTFX
         oyvds5b/0eQd2AOD82nJXMTaZyZIZn8YqcYoIUeO1R3LM3W7XhT0CVE+wfeRNXEc0T2N
         B3telo+30I6uICzHpX4PpHDaMpNwbbWp8HLKWZiY3fm76t72/fM2j6SRmq3dtLBF0Bvd
         uES7nPt30MS+w61eSEYVhaUsPY+1utKefJYoKX+FMHce3l77GXp02AJugO7IE0EO1qnz
         M9zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138849; x=1798743649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UBfYc4CIsUgISg3xgekB9wUpy5SX/2f1rtTRRkbyX+0=;
        b=xc60Z3iGgKbPxziR7MHS2JE/tKlmv2/rDPI5IYk2vyRLzBFIwD4hAUciIEZVtkqYUt
         S9skVj4+uhvG5UnENvtGUOiYTiE2MjOgM/EdKtl3pjBkeKX4DROxXn4wNwNyr39B6icw
         FurKzcPSzB3NT+ztVPUVuS0KMV4buTOWrXOIuhv6CbzGrELHRhs9lRUgXBhoQvQV+FTI
         zOI0dlgpZ5TWo+Dvyv2r6yG17t0TkhSY7mh1svnfkKnf6tpgidqt0WIDqUXa0oYH391x
         6q9AGQwi9Q7xJT+Ve56Pmbyca7mPePpY1WgBaltbrIdigs/NDD0sMxXV6BknNCJ7anph
         u/gg==
X-Forwarded-Encrypted: i=1; AL+hErGz6C6Y2W/XGJ5r5gdoyC2KYsdLTOL37kc0LDCvS2PMq2UkHDnYmIYM8N9RVCEfY3gHt+FRMSHcyVj7PYYvJhkH@lists.infradead.org
X-Gm-Message-State: AB4q+uGGUtKDOoIY5GBHV4LFkSr7eib06uD1NP5zXAXFpk2FFnFH88x0
	JjcdLvzsLQ7Ixx8oq0RZ4PjcSOrYJZ1a+qULyrm8PwjmruGrYh6nkOZ7gtvzVnh1mQ97fxb+UHy
	FtBXwvbIzAMGGKnYneOo7oh5iNynWB20=
X-Gm-Gg: AZFdTZcN3TkRXAWoV5ryS88gqu2dRKrlbsWpawWplMpiZo15FFqnhO//z31ZzTDtOLr
	Jjqij7mte1yQ+E6bZiGbl7zfSjRpLeGfwxj6inEe/rgN5lXXL6Nq6Ayk0vrJujx/nUkh6Z3TL2K
	qvP5xmKOdwfMdVI8IRjGYUqQTi9MOfXG2mv5knykPifPKS+e08+01BVL52gcZ//eWu7d4sZPoy4
	1UcAAH0/cLqNX7I/yu8HZxNX/zFDA8+XkbikQOj1n31+HeV38RDs4IKDEPb05ta9ru1fMTNks3+
	g9wBywXmhZn2zEKh3aWRfwbbJY94Gris/39GAsSChTd4xMW68sWQTvRORZ2sy9O05fQP5iZ1kAK
	EYsm53io0/jNGzOQMVUigElVsOxRB7+4CEa8OMuolDEr/Klj9+KYo0sA38SRfi459KCOdhEBM2J
	zJ3qeZ9fWA6HKHIXn8D9Gk+wlqkPqAJQ4gavi6GNE4A3FNFsYbrvSKcnxmD9l3Wzy3e1RWL7NKH
	eDRfw==
X-Received: by 2002:a05:6402:c9f0:b0:6c6:7d64:4bfa with SMTP id
 4fb4d7f45d1cf-6d2ff5e6d67mr5739166a12.23.1798138848552; Thu, 24 Dec 2026
 11:00:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Thu, 24 Dec 2026 16:00:36 -0300
X-Gm-Features: Aa3M54qXh-v63yvyWc5QHo8YSHZ3mPuzv8G0AYIMKuaip--323Agjqhgnb1uxU8
Message-ID: <CAAc-3v+iYy9kK-O1wZnQVQ=D99jQxw6jFa=N6xiZK7NQ3NxFPA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>, Linus Walleij <linusw@kernel.org>, 
	Jernej Skrabec <jernej@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, Norman Herms <dockseed@proton.me>, 
	"Alastair D'Silva" <alastair@d-silva.org>, linux-gpio@vger.kernel.org, 
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_110051_217714_6E12F767 
X-CRM114-Status: GOOD (  39.78  )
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

Hi Chen-Yu,

> Getting the SoC version over to the pinctrl driver is a separate issue
> though.

In my original A733 pinctrl series [1] I used
arm_smccc_get_soc_id_version() and arm_smccc_get_soc_id_revision()
for this. My Cubie A7Z reported revision 1 (Rev B). I'm not sure
how widely SMCCC_SOC_ID is supported across A733 firmware versions.

Back in October I noticed the different POW_VAL polarities in the
BSP and the revision check in boot0 [2]. I only had Rev B hardware,
so I couldn't tell whether the SEL encoding itself differed. Your
Rev A results seem to explain the discrepancy.

I don't have access to the board at the moment, but here are some
readings from earlier tests on my Cubie A7Z.

  GPIO_POW_MOD_SEL
    Cold FEL, no SD card              0x0aaaa69a
    SPL/TF-A/U-Boot, no vendor boot0  0x0aaaa6aa
    After vendor boot0                0x01155550

  With Enzo's v3
    GPIO_POW_MOD_SEL                  0x05555555
    SGPIO_POW_MOD_SEL                 0x00055555

One thing to watch for when comparing POW_VAL across boards is
whether Linux has already disabled unused regulators. In November
I saw the following on the A7Z:

  GPIO_POW_VAL
    Before regulator cleanup          0x020bb880
    After regulator cleanup           0x020fb8c0

PD and PJ both changed from 0b10 to 0b11 when their shared supply
(SWOUT1) was disabled. PG, the bank Enzo asked about, read 0b11
with its supply both on and off. PC/PE/PK read 0b00 with their
1.8 V supplies enabled.

I also tried changing just the PF field in GPIO_POW_MOD_SEL from
U-Boot before booting the vendor 5.15 kernel. With 0b10 I got 22
SDR104 read timeouts and couldn't mount the rootfs. With 0b01 and
0b11 I reached the login prompt. That was one run per setting
with the same card.

I'll check the full set of registers you asked for in early January
when I have access to the board again.

[1] https://lore.kernel.org/r/20261012184130.548261-2-vinicius.eduardo.pedr=
osa@gmail.com
[2] https://lore.kernel.org/r/20261014183516.172060-1-vinicius.eduardo.pedr=
osa@gmail.com

Thanks,
Vinicius


On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai <wens@kernel.org> wrote:
> On Fri, Dec 25, 2026 at 12:34=E2=80=AFAM Enzo Adriano
> <enzo.adriano.code@gmail.com> wrote:
> >
> > Hi Chen-Yu,
> >
> > On Mon, Dec 21, 2026 at 09:13:56PM +0800, Chen-Yu Tsai wrote:
> > > - Writing 0b10 (0xaaaaaaaa) enables adaptive mode as intended, restor=
ing
> > >   1.8 V eMMC at 150 MHz 8-bit HS200 while keeping 3.3 V banks (SD car=
d
> > >   on PF and RGMII Gigabit Ethernet on PH) working simultaneously.
> >
> > Could we check PC on the Cubie A7S before changing all the banks on
> > both PIO controllers? Norman reported that with PC left at 0b10 by
> > the boot chain, mmc_select_hs400es failed with -110 on his A7S [1].
> > Both 0b01 and 0b11 worked for him.
>
> AFAIK, HS400 is not supported in mainline, but HS200 is probably a good
> enough test case.
>
> > That's a different failure from the -EILSEQ at 50 MHz on the A7A.
> > Norman, could you check whether your A7S still reaches HS400ES with
> > this patch, and whether HS200 works if you limit it to that mode?
> >
> > > which states that the GPIO groups default to adaptive mode and that
> > > "In adaptive mode, each bit is set as 10 in GPIO_POW_MOD_SEL."
> >
> > Which revision are you using? In A733 User Manual V1.00, section
> > 18.14.4.6 gives 3.3 V as the default and says to use 0b01 for adaptive
> > mode except on C/E/K, where it says 0b10. Section 18.14.3.6 gives 2
> > for adaptive mode, but the tables in 18.14.6.1 and 18.14.7.20 list
> > 0b01 as auto and 0b10 as 3.3 V.
>
> Mine is v0.92.
>
> > Could you share GPIO_POW_MOD_SEL (0x02000040) and GPIO_POW_VAL
> > (0x02000048) on the A7A for the failing and working cases, and check
>
> On my Radxa Cubie A7A:
> - VER_REG (0x03000024, read with bit 15 set): 0x19038100 -> bits [2:0] =
=3D 0
>   (Rev A)
> - GPIO_POW_VAL (0x02000048): 0x01045440 (unchanged across all
>   GPIO_POW_MOD_SEL settings):
>     PC/PE/PK (1.8 V)             =3D 00
>     PD/PF/PG/PH/PJ/VCCIO (3.3 V) =3D 01
> - SGPIO_POW_VAL (0x07025348): 0x00000005 (PL/PM 3.3 V =3D 01)
>
> > whether changing just PC (bits 5:4 of GPIO_POW_MOD_SEL) is enough?
>
> Testing all four 2-bit values in GPIO_POW_MOD_SEL on both a 1.8 V bank
> (PC, eMMC 150 MHz HS200) and a 3.3 V bank (PH, RGMII GbE):
>
>   value | PC (1.8 V eMMC) | PH (3.3 V RGMII) | Rev A meaning
>   ------+-----------------+------------------+---------------
>    0b00 | PASS            | FAIL             | forced 1.8 V
>    0b01 | FAIL (-110)     | PASS             | forced 3.3 V
>    0b10 | PASS            | PASS             | auto (default)
>    0b11 | FAIL (-110)     | PASS             | forced 3.3 V
>
> Meanwhile, Norman's Cubie A7S results (PC failing HS400ES at 0b10 and
> passing at 0b01/0b11; PF using 0b01=3Dauto, 0b10=3D3.3 V, 0b11=3D1.8 V) m=
atch
> the Rev B table in 18.14.6.1 -- including on PC.
>
> > PF and PH working at 3.3 V would be consistent with either fixed
> > 3.3 V or auto. One other bank to check is PG on the Cubie A7Z, where
> > sun60i-a733-cubie-a7z.dts specifies a 1.8 V supply.
>
> Well that only narrowly covers the current boards. The driver should
> work regardless of what the board wants. Maybe some board wants 1.8V
> for other pin groups.
>
> The crazy part is that it seems there are different revisions for the
> chip, as seen in the vendor BSP:
>
> A733 Rev B (SUNXI_SOC_VER_B, VER_REG 0x03000024 bits [2:0] =3D=3D 1) chan=
ged
> the withstand-voltage logic compared to Rev A (bits [2:0] =3D=3D 0):
> - BSP pinctrl-sun60iw2.c switches from SUNXI_PCTL_HW_TYPE_4 (Rev A) to
>   SUNXI_PCTL_HW_TYPE_10 (Rev B, setting auto_power_detect_mode_reverse).
> - U-Boot board_sun60iw2.c inverts GPIO_POW_VAL on Rev B for every bank
>   except C/E/K (0 =3D 3.3 V, 1 =3D 1.8 V), whereas Rev A uses 0 =3D 1.8 V=
,
>   1 =3D 3.3 V on all banks.
>
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:
>
>   ORIG=3D$(devmem 0x03000024)
>   devmem 0x03000024 32 $(printf "0x%08x" $((ORIG | 0x8000)))
>   devmem 0x03000024
>   devmem 0x03000024 32 $ORIG
>   devmem 0x02000040
>   devmem 0x02000048
>   devmem 0x07025340
>   devmem 0x07025348
>
> Once we confirm the Rev A vs Rev B split across boards, we can select
> 0xaaaaaaaa on Rev A and 0x55555555 on Rev B (or handle per-bank manual
> mode per revision) based on the SoC version.
>
> Getting the SoC version over to the pinctrl driver is a separate issue
> though.
>
>
> Thanks
> ChenYu
>
>
> Rant: Who thought it was a good idea to change hardware behavior
> mid-production?
>
> > I haven't tested this patch. I don't have eMMC on my A7S to check PC.
> >
> > [1] https://lore.kernel.org/r/wzwsbUKM-fEhYpTIhswvHly5oyuMCPDOExJEWjbSf=
-OS3Lrwx2H_l9CUfuMITJUK5CyEz4pNojUFRzjDDczUQmX_LmSWwF7DVSceD34XeHY=3D@proto=
n.me
> >
> > Thanks,
> > Enzo

