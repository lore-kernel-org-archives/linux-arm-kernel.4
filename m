Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC6B606A327
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 23:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yHsPHDLt;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jv4NMO5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=; b=yHsPHDLtaTAzfA
	k2lwaVrN8wJaXweLQLVnRBdnJzNiVjMXNR2ZXwlYclFDU1yD+klEuRcakQF8T2Pv9UVGDyf5INyn7
	NDo9YxgbEZqPW4v+WwXceW1zR5nouibkR2sg7e63+1C7CsBSeMHRz4t3JDpSZ1IeLGjl74hhg98iB
	xl0dScu+S20cq6EtBq1YE1EXQlu/1Vpyeofb+0r1gJhtjEdygZYWDJ4HSsRvCigxItIO2OC9KxTdr
	jzjXq2Yj5odYBc1ZQqc8Un0qaV6+DqF1Q6WB8YcZ/7H5KjaLnhe3Xoi1+j4qmXNwe09Xksah1W1/T
	rhDuis9Ko97l/1W/iaWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMO-00000009foD-0pMQ;
	Tue, 01 Dec 2026 23:34:08 +0000
Received: from mail-oa1-x2a.google.com ([2001:4860:4864:20::2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMJ-00000009fn5-0On6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 23:34:06 +0000
Received: by mail-oa1-x2a.google.com with SMTP id 586e51a60fabf-451a49abd8aso11572828fac.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 15:34:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796168041; cv=none;
        d=google.com; s=arc-20260327;
        b=APjPAynNzJCpgbViEHLGEPN1qn1X56aBkBAS4Tkmls+lk82lrghc0OqgduJVWn9s5z
         0fQ8z+7rmSgR4I+kFC3uucYjI7UGFa2/0wP+yHlC1aGYhIucDnu+IfzOcN6IyIS8rT+5
         l41ssjw6Xw1YMe9TbXhq7N7M1bB3GyuodflgLeVOJovC+Us6AWE0Qb90Bo+L1KNemOwa
         VvTYApUibSyGdwMK7nG4iqKV+EyWxjv0iH6HQOE04N3x2SLGU7KAPA80rkRdpOovPvor
         6h5ilNkOsAU8niLJ9M7giAnb0ArycFRzpZwzIhN5NrNHb0AsYY2LwjcVB2k+XKwR76f6
         CQ+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        fh=nkdGNgYkvM+cIEQYNT6dKu+g0BMpey7il7g1CJqZ2a8=;
        b=KC08iWY/f3AoSB6kSQW8Rk5JcsFbvXJUMvDV0n+kae7dbbQnv/YjeegzxZZbfG0aTV
         d/JdUO911sGudhFE3eeet8+Hrx+MV5Z5fQ6q4C922oEURemCh/sTe6fUsWEHyaVjAsXX
         3Z316a0AwNOSPsN6I1Jq+5iWHiscJYu7Po9m6Wu1PPk0cHTpMsENZ2vcMzeFSSpZTxiP
         YVJ+Si3MYgS1fPCGTBfjRGuq8fsmq9Z+LSYR8OgoO+yzgUlESYttwtcBIVP8otuPO9fu
         vEbKZ/6Rer54wy2YDCQ4s75UHR8Ult7lyFbPDpSiBagZw+EjHc4yaNlq9ZCbOLxNB88p
         gRtA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796168041; x=1796772841; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=Jv4NMO5njJRx4nepSG0j1v0IVfTZhctEjygfC+llbKdHVLCMKIFTgCE2A6IRPN8Pbm
         RhBr9GZ78AGobBdL456vDsrtogfBvXTXIpmnavZSPYWMvPyfTxzXBgQ3LeJfBn/vicxf
         Bc/awJ61mQI6g3Zjji5ooYRYfg+GUoGWCNwXxA8cYb1fpS3LE5yMNA0Enp6fEPk791VJ
         eVqh8Kyfpj0zTujgzHhC6jYLSinqFRKOOH9dZ57lDo0UVlUiYyfl5awG2zYGDM474T7e
         dAmzg1kUD9IatiKV97yf9Vf1bBsMgUI+s6cBgIE64XW11QXkUqnlWj1B6uuR1SmFG18N
         ZlIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168041; x=1796772841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=TlBbmkVSupz21zEbCUtYZ+rFKt46mEse4kdxqXIhT5K6elH6U3QUdf9ru9Yhlvd+HQ
         Clb7AZnfL8hQY6H8KZCVEmC2eTKVWb26W9oMLj1ovvHlEDZxCRzONXvG3fkmzPDfljJg
         OaHnw8Y3lsu7nlMHaOmdFGIpWolPwwgLlEPHFZEsAJANrv5qOG52ElQQALH9J/08yQV8
         u4OFkWuryfjy6iwjGFJdtymoxzQmL6RiT2c1v6E/Lbwu8Zegk85JZkYyvkuZbS5SKslx
         BT6N/8PEYOgtaYu0gD6LEjwzTYYnW9opo00TGC4sUq46qSnQcIoPvMM2MYpSUUHisVlI
         ih6A==
X-Forwarded-Encrypted: i=1; AL+hErHHL1pvtw696Cdl60pr0xijsBmoi2lW6/MYOWoW0gRKQrPEu//Rz/k22fY0qbYBqsNxD1IVLLsllbxGqU2V+MHr@lists.infradead.org
X-Gm-Message-State: APuU4Z9gxD3xkA+BYKQWllHe7YAaP005gNiOctI0LOk1emfoWw+bZw6S
	skVQD1ofbIvfiGOSjjw30CbrcrXoBb2NBQm1yY1TpbZgde07k34Svo56Jxj7iuknjZ0ugLp31+5
	L20lkdv49PGVqbMgaXmvkhVNteiOB9UX9d8lot1bG
X-Gm-Gg: AZFdTZeKv9d2UTuJ/K34ZUvS8QHDvXBTf/Up9wpGjpXhZduE0VqaLlV7zatizUoDTs9
	vyeqM1w66k7eUiAhNF8rIs2XdqE4Ofyun6B7qSL2kkcWxf4po89Glk7fKlTCLIiJUuteg2PNAv0
	SEcs/uQL1ECTeUGA5zF+MuL/+TYHRiHjk8izO2E548z1lyjDglmQEGNs8pzXyvySfmNqXsjvrZa
	JVgt36DxXVE9flkOdg1pWjbK6qFi6e1Q8BzR2kB/9xmBo2wOpbcZxq8lGjYFIy1QZMJ2b4an9bc
	aAgpmO3iRLF6wBBBGOU39d2ElIxEWbSVMYjHXycJHbRXV7v30Wo4D1wLAA482ZeIwJLBNEPPAUI
	3hZaTKAzceue95HzeT1SrKSv4hOyYs/CMzjqXqwVqeQGGbX1Y5qZXxAu9Sm+gnFBOWqw=
X-Received: by 2002:a05:6808:23ca:b0:4b5:5bfd:518f with SMTP id
 5614622812f47-57a08917887mr46974403b6e.21.1796168040508; Tue, 01 Dec 2026
 15:34:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
In-Reply-To: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
From: RD Babiera <rdbabiera@google.com>
Date: Tue, 1 Dec 2026 15:33:49 -0800
X-Gm-Features: Aa3M54phvAhw7Hz9EPNNPnAG8f_2vQUdjbx-tIDsNoMUu7biJ3JOVsh2pA-OSvY
Message-ID: <CALzBnUFxSotjhZSFc2y===DuvAusxiq_Ft6dSNW6rzmbbD5pQg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153403_153611_75BBD16B 
X-CRM114-Status: GOOD (  26.85  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andr=C3=A9,

Thanks for taking the time to track and test this issue.

Adding my observations below:

On Thu, Nov 19, 2026 at 2:47=E2=80=AFAM Andr=C3=A9 Draszik <andre.draszik@l=
inaro.org> wrote:
>
> google_usb3_phy_init() assumes that the PHY is in reset and that the
> Type-C Assist (TCA) block is in its power-on state. Neither is the
> case when the driver probes for the first time on Pixel 10, where the
> boot loader has used USB before: the PHY is out of reset and
> operational (lane0 phystatus is low right away, whereas it takes about
> 12ms for a PHY that really was in reset), and the TCA has been
> switched to USB already (TCA_TCPC reads 0x1).
>
> When the PHY is initialised in that state, the soft reset of the DWC3
> controller hangs in about one out of four boots on blazer (Pixel 10
> Pro, 12 of 50 boots), with DCTL.CSFTRST still set seconds later:
>
>     dwc3-google c400000.usb: DWC3 controller soft reset failed.
>     dwc3-google c400000.usb: error -ETIMEDOUT: failed to initialize core
>
> In addition, google_usb3_phy_power_on() waits for the TCA to report
> that the transition to 'no connection' has completed. The TCA starts
> that transition by itself after a power-on reset (TCA_TCPC resets to a
> request for it). Without a power-on reset there is no such transition,
> and the wait only succeeds as long as the event is still pending from
> earlier. Just asserting the PHY resets before initialising the PHY is
> therefore not enough: the event was gone in 8 of 32 boots then, and
> powering on the PHY failed with "PoR->NC transition timeout".
>
> So, before initialising the PHY:
> * assert its resets and drop the reference clock request, which is the
>   state google_usb3_phy_exit() leaves the PHY in
> * clear the TCA's events and request the transition to 'no
>   connection', so that google_usb3_phy_power_on() waits for a
>   transition that this initialisation has caused
>
> The resets are kept asserted for 1ms. That is the duration that has
> been tested, not a documented requirement.
>
> With this, USB came up in 20 of 20 boots on blazer, and in 25 of 25
> re-probes of the controller (unbind and bind of dwc3-google).
>
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

Reviewed-by: RD Babiera <rdbabiera@google.com>
Tested-by: RD Babiera <rdbabiera@google.com>

> +
> +       /*
> +        * Request the transition to 'no connection' the TCA does by itse=
lf
> +        * after a power-on reset, and clear the events of what happened
> +        * before: google_usb3_phy_power_on() waits for it to complete.
> +        */
> +       reg =3D readl(gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(reg, gphy->usb3_tca_base + TCA_INTR_STS_OFFSET);
> +       writel(TCA_TCPC_VALID, gphy->usb3_tca_base + TCA_TCPC_OFFSET);

There is a workaround for warm boot where if TCA_TCPC is not
its reset value (TCA_TCPC_VALID), then it would be fine to skip
the first wait_tca_xa_ack in google_usb3_phy_power_on.

But, since the register value isn't propagated until reset is lifted,
the DBG_ registers in usb3_tca_base are identical to cold boot
during phy_init() and phy_power_on() with this change.

I tested this on your same test cases=E2=80=94validating bootloader into
fastboot as well as unbinding and rebinding dwc3-google with the
power domain held on, and superspeed enumeration recovered in
all cases.

>         reg =3D readl(gphy->usb3_tca_base + TCA_CTRLSYNCMODE_CFG1_OFFSET)=
;
>         reg &=3D ~TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL;
>         reg |=3D FIELD_PREP(TCA_CTRLSYNCMODE_CFG1_XA_TIMEOUT_VAL,
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261119-lga-usbphy-init-a624836eff26
>
> Best regards,
> --
> Andr=C3=A9 Draszik <andre.draszik@linaro.org>
>

Best,
RD

