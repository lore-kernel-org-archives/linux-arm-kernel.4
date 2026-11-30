Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D81E606A339
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 10:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EBuNnd/d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1dwS/lF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=; b=EBuNnd/doF8bPW
	fUfAIdcT4fX6QXFTG6/Xy2b5Wl1tY4U8iqkMupdTSREVvwn/xgvM6KuuC2teL7E3lkSMwwI+AgRmd
	0Luy2DOugd6n15OmQ3kic4kEXtOy/q+Tx0LzvwvsrKrucgBVnI4Ux3LdDZCPfaTAJuTF2dK6SSTuI
	yGtqeOHqRQJhRQbgZ1n13BFszkNguOfACv0DbeIQnuf7QxsQ0a6+TS+b7IgHf45bhkwk9OxjbBiu8
	FzFU6npf+R2LFcIQoVduK9NOKLVvmYftsgHYKAZbrGwJbSSmEaQpVuKfmGYp7qhx9RBXs28wHva3B
	FBYWP6W0Bq3Lxn2mZ0Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxxQ-00000003yLn-3WIe;
	Mon, 30 Nov 2026 09:46:00 +0000
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXxxD-00000003yGF-4424
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 09:45:52 +0000
Received: by mail-lj1-x234.google.com with SMTP id 38308e7fff4ca-3adfed9a887so93578611fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 01:45:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796031945; cv=none;
        d=google.com; s=arc-20260327;
        b=VAuyO/fCRkbcmkaww9z38+4LnhlSXkK1uwMDjwrzfdM1sSoBNc8PhYZ3ClFGipjJyv
         0hi/T4z7XSHz+c4B2hOB9nkgi5FM5K/k7paMyBe1bBpiZohLuwVJJPpamOhKqmP2u7KC
         x1MeKxiOknwxI6mAgZ+rKLqyWTMsM8lbCCwhp0JveD+fpiamDfuZheToEGfpnuuDv5hu
         j4OLLLuzCkFxk7Jx0q5MuLliCabihMYWj+Y0bdo+crMn30cnCmfNCzr/tPE3cj18au2r
         TInh6rZTVkA+qDk0RUeDv4+mz1cJkzr/h4kA/j23TkzB59l3CtXqnvCGpj6tpssHqDoO
         Jsgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        fh=xXnL5Wep7KnzSTlOhJAID9FTV5KeYmqBCx4Vut4kWEk=;
        b=ooqPuGBvYcr2kPIfuojZrvrddiy/oryzbdy6gtCs3uaspvdU6LL+Uun0CRX/gMJXBC
         Bao2X01tnPzZrKCBO9TLZ4QM+MZyVpkl/TWRuFDcDdTeubH3lDCCY0+YSk8dMm8CctwR
         0rDnyukJ9dHWoYFH2CAmQ7/lxt3eDFRw+R8hamp2oev6Dw+2Cee0nJ5KGSauQYR8Q6l9
         6rvu/LoWGhlteC6sBZnPa6Y3HVJCgXUx5MskTlsfDF0IhEbijjhUPW3KaNY/fSgeeOxk
         YTp/6us3nQIJw3jys+tt/3Jm9KtS0vwM5uL9s2IxA1LV0SxCzf+bGJaxwdH6STYUy+65
         nNEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796031945; x=1796636745; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=k1dwS/lFucjCwz1HMA7ESJzMcTncneulmR1FmPRWce1VEXsOUusjHK8pgBm3HUHzY9
         L1JfPKnEEtjkQAriSLyvzGnAk8UJwg2XMs8rMQIChrnAtQtUm05DSj06fvNu3W35uEFk
         9wqhiAtUA7qrY+7e03NQFN6nceYsskVRQx44je+3xzmpwrvI2lpRzYIGFAo28Lt7jrVT
         hoG/NLR8XLPsXCfmF5maPSPgcHQ0i4+jSsPwBvbR3/Ek3jOXlq/RuK3yGQ5jWG0l9o9X
         hp9rnNJBuvmzs5by2ba+cCgoIUNG2+9C655HKCmmDNwmh5DgLdNXX6pQt7lNx4z9mQUc
         ajFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031945; x=1796636745;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gc2MxCepDr4VFvWFhVoaq4EppbOfDtXnEwQbmd1F1o8=;
        b=Wuovvw7ZXOtTziX4iWmoeNWLVCvM0tyYUUVCRLfDr4l4U7TcfVZGFku1X4ClTtrVK0
         J8sIgbts+dLAvj4XDPsu7iW4EoNw42UfhTWXw7cqSWI+rXUresHN64e/2LrnqvyIfL1p
         cPQqa08b5cgr1d0new37pHxUJqIUeoU1Ir+97sCugxDwlnJsWO6WwY1o7wrK6FcxJUEP
         QoVei3GlogMnLlU5t+0K+ZCG4v7ICozASUh0Cg7NAn0H59pGCgrPZKmjlgSDOBzXvvt3
         8CQndGjFTzhf4q89vbB6AQmnUqLlaBQ3Q23hiTyhxulTxzdqSh3uAuv+oxxP2zsNQHBT
         jdYg==
X-Forwarded-Encrypted: i=1; AL+hErFH0yB/YNCLSEV981acNQfxgwaMuKgabDswvMxbWXXmrQPoyA1ahSL0zHAA1U2/ttCJ8ZbRtjU5S0Pk/n/h6xqT@lists.infradead.org
X-Gm-Message-State: APuU4Z86nltW64/my+qyhfvAFH6T6qY4yTEhzAchXLXrJ7xLoiSLYcsf
	iSJlGglIsxFhyDP8DjRyjQsHHRC2lbzjcJELqhKPxs2fN87Smxv8iIXfd4NyPVoV7Puy3UdnnBJ
	hx/+dQon8JfF4vz6L4IlmwbQKA2rTGtc=
X-Gm-Gg: AZFdTZfhPlgHNATHZcAvXM9avOttc6c53x0VJ8BJhPNNW6Ur2aeIymNQKJeCgYaW0to
	nndhFcWunKRGpJ+E8glrEE1/JEwffHK95vJNrhxH357CnVAo8WhR2qHYI1Ss6S5oBFCO4HKuQMd
	tFcYJDpBsxIaMn1MyFl8pxp1RHkMCAA7Z6w6O10QhxeTd8gWUOS4zJP0Rpt0d9wYYSSkqg+h00C
	2tQLAHFPJ+VAOEOH0PFSZRk1717zXNXDmQzVeg+KGZdKDDqP/xD6VxB48XQS5gAqkwrSItRxXzz
	dvsRAMQLRfniZD9Oj2eeevuB8VPNo8YLeIHUdecb8uXe4hC7Q8bN4b+vnqkbQ39XpY9z2zk1uVx
	d9MR7lDour8+2xiMk8cBsPNvFqJ44CXGBrUqyoFM7CpG498NomVPnQqZDH5fw8GlLD4lnwjOcH9
	LCkFZghiyPEfsc+uR1uq2drshW1PXKSLQ9Ng==
X-Received: by 2002:a05:6512:b9a:b0:5c3:3776:a345 with SMTP id
 2adb3069b0e04-5c33776a3efmr3376696e87.61.1796031945199; Mon, 30 Nov 2026
 01:45:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260827175850.89395-1-gvalkov@gmail.com> <20260827175850.89395-3-gvalkov@gmail.com>
 <87jyly1esi.fsf@BLaptop.bootlin.com>
In-Reply-To: <87jyly1esi.fsf@BLaptop.bootlin.com>
From: George Valkov <gvalkov@gmail.com>
Date: Mon, 30 Nov 2026 11:45:33 +0200
X-Gm-Features: Aa3M54oBedt9oFFS-05juKMo4B0-2-F5WYQJFHUVnPAP9rGEPU9WVQCdfUfVR78
Message-ID: <CADOrJmYw8J7kH+wAhK6P8_J432R2Usn0Tv+Xc73pwFOaXM=_xA@mail.gmail.com>
Subject: Re: [PATCH v9 3/3] ARM: dts: armada: WRT3200ACM: add marvell,invalid-reg-hint-in-rom
To: Gregory CLEMENT <gregory.clement@bootlin.com>
Cc: briannorris@chromium.org, johannes@sipsolutions.net, andrew@lunn.ch, 
	krzk+dt@kernel.org, francesco@dolcini.it, johannes.berg@intel.com, 
	kees@kernel.org, miriam.rachel.korenblit@intel.com, rongqianfeng@vivo.com, 
	wenst@chromium.org, rafael.beims@toradex.com, avraham.stern@intel.com, 
	error27@gmail.com, s.kerkmann@pengutronix.de, sebastian.hesselbarth@gmail.com, 
	robh@kernel.org, conor+dt@kernel.org, Frank.Li@nxp.com, 
	chunfan.chen@gmail.com, arend.vanspriel@broadcom.com, 
	peddolla.reddy@oss.qualcomm.com, linux-arm-kernel@lists.infradead.org, 
	linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_014548_147191_B33859E1 
X-CRM114-Status: GOOD (  26.96  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Gregory, and thank you for the update!
Is there anything else which I need to do or just wait
for the last patch to get accepted and backport to OpenWrt?

Georgi

On Fri, 27 Nov 2026 at 17:21, Gregory CLEMENT
<gregory.clement@bootlin.com> wrote:
>
> Hello Georgi,
>
> > WRT3200ACM and WRT32x routers always report a fixed US regulatory domai=
n
> > from the mwifiex ROM, which conflicts with the platform regulatory
> > configuration on units sold outside the US market. For example:
> > - phy0 mwlwifi 5 GHz, hard-coded region 98 EU mapped to FR
> > - phy1 mwlwifi 2.4 GHz, hard-coded region 98 EU mapped to FR
> > - phy2 mwifiex 2.4 and 5 GHz, hard-coded region US
> >
> > When the system boots, it detects a conflict between the user selected
> > region and the radios, e.g. BG FR US, and applies extreme restrictions,
> > preventing phy0 from starting on any DFS channel. phy2 works.
> >
> > Add node wifi@1 with a flag marvell,invalid-reg-hint-in-rom to the
> > WRT3200ACM device-tree, which signals mwifiex that its regulatory
> > hint from ROM conflicts with the platform and should be ignored, so the
> > platform regulatory domain can be used. This does not allow the user to
> > change the regulatory config of any radio. It only allows phy0 to start
> > and operate according to its certified configuration. All radios in
> > WRT3200ACM/WRT32x are locked to the hard-coded configuration for which
> > they are certified.
> >
> > On WRT3200ACM, the platform configuration is stored on the devinfo mtd3
> > partition, which is read-only: cert_region=3DEU modelNumber=3DWRT3200AC=
M-EU
> >
> > The Linux kernel sources do not have support for WRT32x. An equivalent
> > patch for these routers has to be sent to OpenWrt.
> >
> > [1] https://github.com/kaloz/mwlwifi/issues/173#issuecomment-307879699
> > [2] https://github.com/openwrt/openwrt/issues/9956
>
> the binding and the driver was merged, let's apply the dt now
>
> Applied on mvebu/dt
>
> Thanks,
>
> Gregory
>
> >
> > Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
> > ---
> >  arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts | 9 +++++++++
> >  1 file changed, 9 insertions(+)
> >
> > diff --git a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts b/a=
rch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > index 4ab45f294de2..2bf29981a031 100644
> > --- a/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > +++ b/arch/arm/boot/dts/marvell/armada-385-linksys-rango.dts
> > @@ -165,6 +165,15 @@ &sdhci {
> >       wp-inverted;
> >       bus-width =3D <8>;
> >       status =3D "okay";
> > +
> > +     #address-cells =3D <1>;
> > +     #size-cells =3D <0>;
> > +
> > +     wifi@1 {
> > +             compatible =3D "marvell,sd8897";
> > +             reg =3D <1>;
> > +             marvell,invalid-reg-hint-in-rom;
> > +     };
> >  };
> >
> >  &usb3_1_vbus {
> > --
> > 2.55.0
> >
>
> --
> Gr=C3=A9gory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com

