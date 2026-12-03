Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62530606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N58LpYm8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FfP7soxn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:
	Content-Transfer-Encoding:Cc:Date:In-Reply-To:From:Subject:Mime-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=; b=N58LpYm8U4E1f2
	1ajgEhUthFWNi2dlWnxWA5XbToQ3W1RIybXQdHE1qdn5e+/4xQ+o62Y0wn70IorPM4eFvcPzc1TM3
	9ZNzy5ou2hUEqb/mYc5AVH6vuEZ7W63D3PO1jDg85uHU9lOvBG76WC1JjbPpW/UQduOS6aSW9qqxG
	qeEwUpZxf1y5xckcSuW0tdQcqKrD7+FQv+ceE3o+fpZKr0ryZ1317K8QoNUvkvR7B0LmpS8QOfq7c
	ACs2EZjL9qHu6afP7njrpAZdkhtADHccae5LGLkKgzvrq8BsMmG6/gH00P0sLEq9AZyEoOB8zruew
	/inKRK6KjfvHIRLU2X8Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8BC-0000000F1PX-0Q1m;
	Thu, 03 Dec 2026 14:53:02 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8B9-0000000F1NZ-2c7e
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:53:00 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8a070781f63so6925484b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309579; x=1796914379; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=FfP7soxn+ZdjqFg67GGmvGQ7gG1YgJEnrvrtyM/0YBQQGc+XMFzpINbZNKqLDjP2kn
         IWSxGHKF4nf/re8V4MsdIKvYoAWA0kGy/fTerLaA/zVj57QpkzGRNqqCdOESebHtcHCb
         wlgonUGTo1igdcsCnCZR1e6Kk2aJoE0sTXuj3zI65jZN1V98aR6ff1U4RvkTKNK1B+5H
         WZAcuPYVayg8FT7u+1gC38waDrygDNOQfPVsJYJnddYFJJA19Dsz6XOQroLRTcpGsHqy
         TZOLfsXp58MsUTrrQ6UEMWZqqQudvaMJaOCaOGC3HPQRHxF4iutQLEUGtIh0lciS6Te8
         dIKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309579; x=1796914379;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=37L16kTNskixuVmKv9R4wjjzerSn24cmIG6Owcpsc8E=;
        b=U1IHAf8PDxPpu0P/m+SVvBgYtSz2sTRzqdflGUnVjAeF0wEjWdx21rOKKZMNQmlRdA
         kPHWwVdsE4avg0HAsqM7zL1OU5GcmhGxgNoa6scwGrjkIdv7mvE59MXYbX01SdoPgORG
         hyDqlbc/gj96dSQ1gwiPprdjlnBTLJGH0dFY5jJ6qYrIra4pxCTCsV2Zw6eRUYs+Y2JB
         7bRH8eeo3MvLc3m5k/4A9QstUPrv4D4VjcR/QbJNTaBbQJR2iOcfp9VADj2Tz3jIy0oz
         2yep7Xozu1waMuwrt4sNi7uiJhRZxMeV0cPoMIQnN+fRqKwSE9Z+Ut7oFp/85mVZ8p0N
         cQmQ==
X-Forwarded-Encrypted: i=1; AL+hErFXcSxQh0h1x9dtIiZnQYLEpU4/rI0yn3G0YZByN/+VBLBEiK5kesisN/OuYUqgF5nJLlOrMx9KDuwEj9J+UbLe@lists.infradead.org
X-Gm-Message-State: APuU4Z8I7LUfMULA5yNbJCsky3P+RZD6fhCVrbVFlB2HQNkXMTWwBB6o
	b97z5CotLMFdbIUcZdKfWPQrgTyIYollqG8YKh5hetNlqPUEPp6aP7o=
X-Gm-Gg: AZFdTZflPcdU81sz+86roAHXqxZ0oibuqjF/xNUNNlUDk38ZgXmL9XKUW+hMn0w1rR+
	6dCYBVZdKLzTG67ckvJyqw8fhvjb9EQwQyrGl/vf9hU0Hik78OcDTOu3hAwqePDFYrRwCEHEv2P
	yeoz1meeAb2AR0xNGCMYFRNFKZBQNHcsLUeyraRitic6Hixxjh1HSHv85dW+NQwDDWK8wfNdzrE
	Fvz2Cbbf6fqf6h0VgQD5CdcRQ0/Gc1bQRCtHy99cQGTiVvK4ZtGXyU01I8lAIfFhEw+9q8FoE5g
	cFVPHUArT3NyPgnnfs0QvzxFo+k+NWjWrbPImoFaa1Nn4Tc6Q9UC7ow0fV6m7IZXmmDZiCeJJ+T
	mcHkRfa8kcE4b7JCydzTQvwF8CSVaLPyQfnUGNES0SLpcY1xPWi5EcKhj8tKlO1/Tx7N/64lLMT
	Y0r4KIAKDOEPli4iOPuqTJerqgGXpXWl9Cr57y14A0bhmYcxibmNFfC+szTb1wlZeJSawz/Q5dy
	gGJLmvic7h+ZAoahFmzXvF9LFlMw6SXa20V/iZIbJp3BRphNJ0lcJoug1M98D/8oeLjO8hl2o8/
	DkkQRwYczkCpmc+rcz0yG0p9zB2jt8TNAR6cItPMSpjYM8mgLfMfvDot3/LD
X-Received: by 2002:a05:6a00:420b:b0:8dc:d264:1841 with SMTP id d2e1a72fcca58-8dcd2641a31mr2413515b3a.28.1796309578100;
        Thu, 03 Dec 2026 06:52:58 -0800 (PST)
Received: from smtpclient.apple ([2406:3003:2002:639c:98c9:2a07:bd34:e694])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm24207908b3a.28.2026.12.03.06.52.54
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:52:57 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
From: Yige Jiang <yigejiang86@gmail.com>
In-Reply-To: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Date: Thu, 3 Dec 2026 22:52:42 +0800
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Rob Herring <robh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <5B25E65D-F789-4ECD-A491-E87E6A2DA2E4@gmail.com>
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
 <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>
X-Mailer: Apple Mail (2.3864.600.51.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_065259_666750_28F5C209 
X-CRM114-Status: GOOD (  24.93  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for pointing this out and V2 has been sent.=20

Best,
Yige

> On Dec 3, 2026, at 10:20=E2=80=AFPM, Sergio Paracuellos =
<sergio.paracuellos@gmail.com> wrote:
>=20
> Hi,
>=20
> Thanks for your patch.
>=20
> On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang =
<yigejiang86@gmail.com> wrote:
>>=20
>> mt7621_pcie_parse_port() takes an exclusive reset control for each
>> root port and adds the port to pcie->ports. If a later port then =
fails
>> to parse, for instance because its PHY or reset GPIO returns
>> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
>> controls of the ports already on the list. A failure of
>> mt7621_pcie_register_host() returns without putting them as well.
>>=20
>> On the next probe attempt, of_reset_control_get_exclusive() for an
>> earlier port finds its reset control still acquired, warns and =
returns
>> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, =
so
>> probe continues with an error pointer as that port's reset control, =
and
>> the later assert and deassert calls warn and fail.
>>=20
>> Jump to remove_resets in both cases, as the =
mt7621_pcie_enable_ports()
>> failure path already does.
>>=20
>> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host =
controller driver")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>> ---
>> Based on linux-next next-20261109 (630059a5a632).
>> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, =
COMPILE_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
>> No hardware or runtime test was performed.
>> Hit when a later root port's PHY or reset GPIO defers (or its DT node =
is malformed) after an earlier port took its reset, or when =
pci_host_probe() fails.
>>=20
>> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak =
on PHY initialization failure" (now in linux-next as db7c929526a3), =
which covers the mt7621_pcie_init_ports() path; this patch applies on =
top of it (checked against next-20261111).
>>=20
>> drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>> 1 file changed, 6 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/drivers/pci/controller/pcie-mt7621.c =
b/drivers/pci/controller/pcie-mt7621.c
>> index 79f973f8a605..2e5f42cbefb0 100644
>> --- a/drivers/pci/controller/pcie-mt7621.c
>> +++ b/drivers/pci/controller/pcie-mt7621.c
>> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>        err =3D mt7621_pcie_parse_dt(pcie);
>>        if (err) {
>>                dev_err(dev, "parsing DT failed\n");
>> -               return err;
>> +               goto remove_resets;
>>        }
>=20
> This is unlikely to happen. However even that, reset resources are
> handled and removed internally on mt7621_pcie_parse_port() on this
> path when reset is already got. Thus, this is not needed at all.
>=20
>>=20
>>        err =3D mt7621_pcie_init_ports(pcie);
>> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct =
platform_device *pdev)
>>                goto remove_resets;
>>        }
>>=20
>> -       return mt7621_pcie_register_host(bridge);
>> +       err =3D mt7621_pcie_register_host(bridge);
>> +       if (err)
>> +               goto remove_resets;
>> +
>> +       return 0;
>=20
> This is correct, though. This calls internally to pci_host_probe() and
> if it fails we should properly remove resets.
>=20
> Can you send v2 with only this change?
>=20
>>=20
>> remove_resets:
>>        list_for_each_entry(port, &pcie->ports, list)
>>=20
>> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
>=20
> Thanks,
>   Sergio Paracuellos



