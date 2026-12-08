Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E440E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1M6qE8OF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gIcPt0DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=; b=1M6qE8OF6JBIbu
	bPb4UcXdeAKJVxEfgQuP/pSK3MOiwqnBtJyDlvVMVkMNikPfJwoghYT+DTboxndZrouyELeo+pdrT
	QmB72lgQLEg+2duaFXpcvfQyP5z76sxxQD04/G2Vbq34uI/iL0XLSLDLMS8RK8xUA1ORehnuUvjVD
	U6p7dM20Uve+I8xBxKoKkYPEZnU0S0FdynXDzG3YCCopA4pbUX8XvlYkvnOTNo+1eL34hUdeeRhVo
	xCPoFi/LMXdC6zEi2DfL3B2XMlxG09LqAG6epKHBJY0BM1CqIPOk0lrOSMZcAC1lMiK2/Vwi9h0aw
	XMgLlJIErHg32it/Cczw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxrS-00000009YxD-23a5;
	Tue, 08 Dec 2026 16:16:14 +0000
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxrO-00000009Yve-2WWI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:16:13 +0000
Received: by mail-yw1-x112e.google.com with SMTP id 00721157ae682-8b4d07494b0so11221167b3.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:16:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746569; cv=none;
        d=google.com; s=arc-20260327;
        b=EFp3C+Y80hNjBaG+jAaAHANWQt2ervdV8Ek1SJeVY3g/ddA7iV05eGA/U7MtwVDSbQ
         vCj1rj7+oFGNMQKRxKXPqiZ83xSyuOPKCRQS1SEEmNOi+8jDD2T/XNH4/hD9jA/Q7k92
         CNlzgGa/iVFXJLgPtK+hQzvXu8adimR2E2aFgkRY1IGnO6Cs8LtJ5WtZeLVf80ngdyTe
         BKRywWH2wzoBHBm3eHxXkjHQOPN8oFQU/X4KWFCxBZ06lkPYKgD0n+IgzlE/iBlA33Eo
         RWFH8Ly1MEKVz4qHJ2COOHDRdwq03v7IWXXmyNVnTSRAN00z7CHWEgonEftQBPe8F8QS
         vxkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        fh=M6QNhPmDvCaUBNjlL6DvYd+Q5Af2unSKkOAs0Cwu9ak=;
        b=dgM1dsm2hZMFG1N2fnvaTMCaxQCbu2Yw6GnB/x+CKORx3NjKBsBPjnZtLGE9Um506y
         rmC2giDaUmu7Bi2wNNbKMxDmhkaLXmNFWWwzWPJEQ0TtpBqeFSgf96J2VglQqrjwJj72
         JjCH4VLy8iHVQreCc/fNzoTGDss6+d696M3IIWQI7TtmJn7lb7md35ADl6w4nGBFiDob
         Feih3WbWcrcZnPz7IhOp4trzZVzZDz7MX27NwKoXV8D625KcoZX1QYHK5W4QppnAtPOU
         BfTUScgc3aJMKAkPb5qWp03aEwN17WlgK92k4iwDb+0Zv2ClYHIpNxMq0jtiCe90ihWb
         Q7sQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746569; x=1797351369; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=gIcPt0DO+GitfnNkqrJn9qJsHicDk4mIwes1JrnNkFLplsgh/CpoYaZVEpmxI2nWyR
         fAS4SeRf8Sf/Ud3m1hjlm56RoDeJkU2tyyXIRsia22HoirtLlX0gGgO2MTw2tGWXnikO
         ER3vnOzxS2ZomQzeND+aihZ/0Wsb84ChJaq81GOHnX3Ox85Iyp37v29XEJlEuFCxAGrS
         BS24EFbYm46FZ72CKrcasPJbaSewhkZrFolvSwqk6MbCRGshfQQ4Gv9OdwrdlA2Qok94
         DLd2YIernc+U3eUdQ8x0/jSRqBBPp7pdvsd4NEcqa7c8nz9H9ErbsUUD8nDPIQ0pUAYw
         bSRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746569; x=1797351369;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdBPxwxLgy1sPHUdnzSQ8eA4EzJinIfbMojSltIADGo=;
        b=0A809KPWc2+YZgk6AtZJQ6dbulO5O71hSrNPO+FARhj3Jviw4QkNCYGakiDgPn4w1g
         82mbqiTWtFofsNDW8isc5lX1GNWBs2BrSVUBpJo0997xHf6bYXddxcsiFiaWVEKwoKCz
         LRAB40DdqUXdKx6uLyr6iynHFnehDHXU9g2y6VV0ZZH5wxjg+RcsK9AgN+JQLrgR+zLn
         GjE/WpjUqJiBKFBpEKBQB0LT+zD4f+3i9IUz05GOiH9xTlA+dvtYAF7n9VBSaH14wJpC
         uhB3yegvm+OlOFYvwDaimyCPSyzWqU1acXXS5K/rEwGvNpMEEd6StVsYzDVtQXFFB7yc
         azhw==
X-Forwarded-Encrypted: i=1; AL+hErGkWchVaH+isl5YTiFOdmg1sjNQzOe85yBRxn5IdRaglBpbo9t1bwto3L+rzRHvxh4wrqmGTDXY97/qCo3UtkSl@lists.infradead.org
X-Gm-Message-State: AB4q+uHmrsObfEs4bvJxXponiKdrBv/uf2oZPBoA5ZIcgSyIDRURNGU5
	p8sn1BPDpr8kxFBoZW6i+y7EpE4C7bm9CiYxRS3vHw/qlNZEAuq5L4MZt6VjgDdiv5QFcuL1FST
	E1PKiCJGBVObT8Vg1ypwH5TSFgTB0atE=
X-Gm-Gg: AZFdTZelpgfQMh4fjyUyrFT3Pf6/W4axmWAMNffpwjVYXHU7APCyoyQvLJW+LGpAEhf
	1EPcaDqSupsctkK9FtgGa5Rsnb2rQnhTtMqhLC1A8iNU1l3i03x8tQFZ3sTWphn9xEYfcIlD/3e
	9Ej+J5oNeaHfbW1qFhhT4c1rTjJXFZJ+03sTkFMg6Nou/LUeg22Tuo7/f98QMBB6d160s9+LDis
	m8HPYKF37ZIpfzE3V/GCYSHyoVvZyX2g+wvL+smguf/WN2zlmFjTz1JmExAmNKb47TkoZwL3zV9
	ucEFHplZh8oFvqxwEVV8Mqlc8t47rzAdxbgNrKjzoBrl/ttwXWFrHqsKBd2lOO+E+ENsEBvQsNM
	uxkgeewz8ac/WbWFnqoHRL6HN/TcxqNUk8W5+d0C//7ZENiYPL8pifOlY/6sIf2fRcaaXoMhuHY
	F0C3G3Cm2jcrVPpDh6uFF2ctdsAnVyLuFam/La4Im2R5qT6UvvTuGf2sFB
X-Received: by 2002:a05:690c:6606:b0:8b3:b01:74c3 with SMTP id
 00721157ae682-8b724e85348mr15554027b3.23.1796746569001; Tue, 08 Dec 2026
 08:16:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks>
In-Reply-To: <20261208114537.148960-1-dev@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:15:56 -0500
X-Gm-Features: Aa3M54qVgaP7F-kRKH7mq2703WFfacQm9_zct4LgRrkOeq_3XxhwKG8s3oPv0KY
Message-ID: <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: Andre Eikmeyer <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_081610_700930_5BB7A901 
X-CRM114-Status: GOOD (  23.56  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andre,

On Tue, Dec 8, 2026 at 6:45=E2=80=AFAM Andre Eikmeyer <dev@deq.rocks> wrote=
:
>
> After ACPI S3 the Bluetooth function of the BCM4377 comes back without
> its firmware. Patch 2 probes it again after such a resume.
>
> When the previous controller is still being released, the re-probe
> registers the new one under another index, which runs into the probe
> return check fixed in patch 1. Patch 1 is a fix on its own and goes
> first.
>
> Because of a hardware erratum the driver keeps ASPM disabled on the
> whole link to the Wi-Fi and Bluetooth chip for as long as it is bound,
> which holds the CPU package at PC3. Patch 3 disables ASPM only while
> the firmware boots and restores it once the firmware runs, also after
> the re-probe from patch 2.
>
> The Wi-Fi function of the same chip needs the same after S3 and goes to
> linux-wireless in "wifi: brcmfmac: pcie: S3 suspend and resume on the
> T2 Mac chips".
>
> Tested on MacBookAir9,1 and MacBookPro15,4.
>
> Changes in v4:
> - Rebase on bluetooth-next
> - Patch 3: restore ASPM when the probe fails before the firmware runs,
>   keep Sven's Acked-by, the change only touches the error path
> - Patch 3: the commit message says only that the package no longer
>   stops at PC3
> - Add Raymond's Tested-by
>
> Changes in v3:
> - Rebase on bluetooth-next
> - Patch 1: shorter subject, add Sven's Reviewed-by from v1
> - Patch 3: add Sven's Acked-by
>
> Changes in v2:
> - Add patch 3, keep ASPM off only while the firmware boots
> - Patches 1 and 2 are unchanged
>
> v3: https://lore.kernel.org/all/20261127132501.262651-1-dev@deq.rocks/
> v2: https://lore.kernel.org/all/20261111120248.21062-1-dev@deq.rocks/
> v1: https://lore.kernel.org/all/20261107154839.89941-1-dev@deq.rocks/
>
> Andre Eikmeyer (3):
>   Bluetooth: hci_bcm4377: check hci_register_dev() for a negative return
>   Bluetooth: hci_bcm4377: probe again after a resume through firmware
>   Bluetooth: hci_bcm4377: keep ASPM off only while the firmware boots
>
>  drivers/bluetooth/hci_bcm4377.c | 103 ++++++++++++++++++++++++++++----
>  1 file changed, 92 insertions(+), 11 deletions(-)
>
>
> base-commit: 37d36a7c7d904fe7f4151c575ddebe2111a7cad1
> --
> 2.56.1

Sashiko flagged several problems with this set:

https://sashiko.dev/#/patchset/20261208114537.148960-1-dev%40deq.rocks

--=20
Luiz Augusto von Dentz

