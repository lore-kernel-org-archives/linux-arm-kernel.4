Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E15606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 23:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K599nEDW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrDDvwLo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=; b=K599nEDW+lmF8+
	HWiEc5XKbCZhjPRsL4gCsUIF+YsK4wR8TTofqRs0D8dO/RkT1JSHSqNGWqbaFN/NzFJsy/hD5gfd9
	MECSKllvfACVpBIo5ajBjgOK1v8hODtLJTelGbtw5fQuPuKGL1VWNHp6/5goZlLsDE2cD0zEtbrWU
	ZlZDmK5MAO/etZ0gp/MvnFoq5mKr/Fgj5HrTogqTI8aTBbCz4BjFre5JmlTJY1lQP0/LCXKW9FqxC
	JJAM++VhWYie0/oWkE8bW/PkF+OzJINsa3TjmuGlaSezazprfpdMl76aN6GoKKobk6U7uaFgC4ddV
	HCFvcHvN+1Qy3p31yzXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVb3-0000000EBp1-3o3v;
	Wed, 23 Dec 2026 23:18:15 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgVb1-0000000EBoL-0uvF
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 23:18:12 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-930c0f9c1b1so291217285a.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 15:18:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798067889; cv=none;
        d=google.com; s=arc-20260327;
        b=qBe6QRljP2eHUxgTPnm7j9k6jc/W1Lp0db4rJcqI3P2UMlLqWrOpIQdKRu9vVu5vQ+
         N0h7qrMAR8YXyFjPS8LopoQrmowo4mkv9Rq/+8yn3q4T4a2e1x3r5KYpmLHetrNO2GNP
         uVt5oPYrmnDsejz3WAjemMhXFuk9En60W7ARhatvbQxx8TOpfZZZMCU/7v1LNJkfRcnN
         Li/MHXGh7k3DP+3JnoHYMOFA+WlU7ZndlUkovR/93skT5s6jGagXI6dncJAxz+MKg2fT
         I650wd5T7/E7Eso0QdKSQh7AoK5FLbThWpHDQLgPWwISdeVIP5TAklM/MMQ/v3+g2jK/
         g9AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        fh=UEXZbuHYoSYuXnIpQl2LGmEDqdvEBwpuIdV/Lwhs9lI=;
        b=r8qSDWxEFkdUF3U6tI1yZSuOsSx/QhGlYhLd9TVc+ht221FB2WqSFCucW3FC1L5MBw
         u4uYsPJlZwo9zyStUqTA8c/RLQ+FJMkhPuzrRmB1l7EJ4kc/d6ZKWo97kgY0JNStW5/v
         hFtwQhS2WDrPLbtKv6/7AhyUovZ5Iok35lUggdb/XD5UBN+xWxyyQjJmWTmWDtEB5Nk5
         ng6b3R8H3ySpHKJRCFRXzKphVWxEufhll60p5MGopbtOR47jw/Zdjaj98VzLstoZIViY
         zQrWTnW7JE+lO8qrki5RK/iMnneDS7mflm6H1bSnuFjUbl99yyBvcT+hrBsegqZoBuAG
         Huog==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067889; x=1798672689; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=xrDDvwLowIYK7ng39PLNdnYVdCBy6yJT3SLbw3DC9yqAXTVkSM8L9H8yYPnqbHV9Ry
         FlPRapXaavn0254WrUthUoo9Dinq6bhvnamEgh+TNqrtY3N7jN0B2aT1FeFJIZ+2Om7y
         HA1qfiR7czQ6hSyubM7U4KhEsTgfwvUqMvBBsHgj8c7iTy+HzVS807hXaKJWFhdqrwJ9
         TFxPBoJ0oMo2xnUV0uZCfJRsX765vDrLrq4fJhEj3SUxg8sRktW2lpmNXA/oltyvLTNX
         9k9ngXSfQHSLjIlcRfeZwFZe496V4hY2yd0I4thxoXuCRZlq+j05pp9rYKtQD/Jw7i01
         TcGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067889; x=1798672689;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pb35BvSkDWNpiW2WZyYcx5gmyDsDZZYQ92YdxFggO40=;
        b=ytbOHAXax5VjNjE05z176C58oZ0bTj1/RDWGn6lQTfeua6NRxTP8Se2Dc3r0RXRg1y
         CwyvxJf4r0jUAOD6JKJeb8jSPLAT1RTQdwlXAmxrEt4AEoGRtuQpRw5nlrW5XMZ75wiz
         JnrH6NhYvnXOCiOZH3Jl/Lj1w8HLi39bsVgKGT30gktNY3htFLPc30cSNwnpe9tVzB0P
         f8plLMNqsNl+4DwPGnhTt6dFM7qP0uqaFzXRy+FBypBSHMb6eAhRyS8I6Yc2CO6M2DJy
         PiTBOCE8G0ZM0ZHEbl4Zs9DBsEm5nOS9vZ/9lnxsxyQofJNtY9KF3EDfQo+VJ7xz3F/P
         JrwA==
X-Forwarded-Encrypted: i=1; AL+hErHdQTzA4uTnjVMogH1wGFyI1fdGUqP8zcPRP2Yr1VAKWMbWWTNTT6Tz+JyUi+7W5oJ1HX3iB+FWkJSmgkNBumMt@lists.infradead.org
X-Gm-Message-State: AB4q+uH0M05HaBzLJCN6ixYeJhTYMEfPFJ5oDAX94r4Tl9d9CljEVKkE
	2zW+HcCR7rb4eaysPPiqTB2nCBgmiIqy7/OwOmNX8BqdA/PPZnZCpqM4LYNAPtAwyhmjx7qVi89
	IVOQu9dbnoKEqOn7f6QJkM6pxWYLWVr0=
X-Gm-Gg: AZFdTZc7E3UoWMuBp8m05NI/rmFjprJ2zifn6sppLWmXwKX7sd7tNa7G7JQV6UFszgO
	hVmSbkYjyda+brKTApMUSTalATCcyXWSptSbm0oAor6/bKiI4wjIHGWQfRdMEJn7equq47479+e
	o5bwoRwcdUK1jqZZ9jkSqNcJrYn16LdvTtibOKdxAZiUl4UFqpDFevE04lPbK4cykz59jfiQTab
	HO5gC9iOCpQbqMT+mtO/0zMEVWHxCFyGZSoHXuGB1KDbsg1SZ54JW5PUS6RnM5/x9QT5/uUTQu/
	yA1DZ7nqgWnCpvh2Gc7F1B4/w9Jsi4WkcYNSNUk704B796XbheWZAV3aWw8cIHdXVyypyPAleF2
	V60QRykJyyYW/Rq8TP3meYwlMHy5477ZiHLj0AMue7MQdkVdI6RHfiRR1bZd0AmK+8+gHCxom/h
	dqXpfuQWlggai07yRuzPJjYPCOWrq8ga49V1agnMw0WitAs09uQ0o/fqBs/sYUnAVIdUZkwe6w5
	LItsy0Wk0rvqKWD623aMy/EMkWUgFG6kvkTZzISM7JXIFvo3NIeQaiiE69TVHIkFyyE68nxYiZ5
	RM+vUiaRC0CRrOeum2ywi/SKFQNHtNlNhNLTxflae4eyaQselQXMAUAHAbFb
X-Received: by 2002:a05:6214:19cb:b0:924:99d4:7527 with SMTP id
 6a1803df08f44-9249fc80f5cmr137407846d6.23.1798067889399; Wed, 23 Dec 2026
 15:18:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211-rpi5-wifi-bt-address-v1-0-63c92e781bb8@gmail.com> <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
In-Reply-To: <1a2a50eafa8.125d72c0832434.2963462842972043228@lucianonery.dev>
From: Will Martindale <wmartindale@gmail.com>
Date: Wed, 23 Dec 2026 15:17:58 -0800
X-Gm-Features: Aa3M54okuWiczJzxZXbs-nwDe6HMRgNDTEjnoTfEgJkDN0TV1HgH6pX8j683ock
Message-ID: <CAEgUAZz6pkp6LKkNVZui5guvjCZ7hY_fynVAKhLmRq4EvBkvyw@mail.gmail.com>
Subject: Re: [PATCH 0/2] arm64: dts: broadcom: bcm2712: rpi-5: Pass the Wi-Fi
 and Bluetooth addresses
To: Luciano Nery <luciano@lucianonery.dev>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	bcm-kernel-feedback-list@broadcom.com, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_151811_297731_4FD3B7BD 
X-CRM114-Status: GOOD (  18.68  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luciano,

Thank you for testing this, and for the exact board and kernel details.
I had no D0 board to boot and had not booted linux-next, so your test
covers both gaps.

Your unpatched boot also shows what I could only guess from the code in
the cover letter: with e0658261d1d2 ("Bluetooth: btbcm: Add default
address for BCM4345C0") and no local-bd-address, BlueZ lists no
controller on the Raspberry Pi 5. That commit is now in mainline, after
v7.4, so patch 2 would be good to have in v7.5 as well.

I will send a v2 with the changes Stefan asked for and add your
Tested-by to both patches.

Thanks,


On Wed, Dec 23, 2026 at 2:39=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:
>
> Hi Will,
>
> I tested both patches together on a D0 board, which your cover letter
> says you could not boot.
>
> Board:  Raspberry Pi 5 Model B Rev 1.1 (2 GB, BCM2712 D0),
>         bootloader 2026-01-21
> Kernel: linux-next next-20261221, bcm2712-d-rpi-5-b.dtb, loaded by the
>         Raspberry Pi bootloader without EDK2
>
> Same kernel image for both boots:
>
>   unpatched: Wi-Fi is b8:27:eb:74:f2:6c. The Bluetooth driver reports
>              the default address 43:45:c0:00:1f:ac and BlueZ lists no
>              controller.
>
>   patched:   the bootloader fills in both properties. Wi-Fi has the
>              board's own address (Ethernet + 1). Bluetooth powers on
>              with the board's own address (Ethernet + 2).
>
> I checked the addresses and that the Bluetooth controller powers on. I
> did not connect to a Wi-Fi network or pair a device.
>
> Tested-by: Luciano Nery <luciano@lucianonery.dev>
>
> Thanks,
> Luciano
>
>


--=20
-Will

