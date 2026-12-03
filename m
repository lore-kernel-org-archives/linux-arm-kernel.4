Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3AD606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 14:21:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DUeLZR2g;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hSSVKw2l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=; b=DUeLZR2gD/0Ztt
	6Y8eYszfYBhLgGUc43HGo1U7F7xzjnhos7UAJnSl0RoW8hwz8yF618+OvhgmwReiGjmvnqvG1r9ix
	RZq5v5N9W8FPdyuCcfEVyFzHryQTgS3fOukbFgMChJfB0IvU2gneUWLKv6JtBB+LIPNSltmM+DvPc
	Jv0T7twgHVuj/sAmh6d+mLKqWxhSeROIJrlsogVqn8sO1gEcQJca1V0MrEQTUtGy2HnrDL7VU+xqW
	u/yXA/zPl3S94qnyQbMq+I5WeXbyjrtvpKsT4KQR6GFsQvvv9x3aORYIkSxuxDKZwlVI/Kzgb4cng
	U/AWxPaedLjwHBBgpQpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7gL-0000000EumN-2L9K;
	Thu, 03 Dec 2026 14:21:09 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7gE-0000000Euib-3j6i
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:21:04 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1a3c08d6928so22192949c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:21:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796307662; cv=none;
        d=google.com; s=arc-20260327;
        b=P8Ga4/PCzLwvLoZWolSfcGq9n3nibduJmbehyXwJ/oK3DNokoiciUbeP4SryUG6HoN
         KKa4gq3HsOnDLnjeEgxksXZR2LChpoBPKhu+/TfkxIOvI6IR/IAPJRTOgCsdChqQ/eHE
         Jvu2qj25O4/BJK8TUUDIfZwX7db6IsdN+I24CPCtqCJ7lLCbpSha1ny8gEWoepcgDCKD
         HKRtm3SNpzgUsmHZ09PGK4mYE3tMAsA9jxunF+UcPFHjAdPjlayCKZGiF6fUMpIyYabr
         wpTAFIh9ytm6X3IaUnTtssjzUVLkO1GT49dTETEcSwU39WZymjc29vS1kaVMTDl3YhUj
         PEqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        fh=yy3+lOaVZPCDZbCAym5T6rhioyKKfOKvEG7Ta4Mdhzk=;
        b=JRGe0uezieKuR+LZ/l64tuRRLomUWaNFh7mPPtOvHh3CuGS65xbO8rUwr2Av7P8oVo
         epVs52neIoz4MiH6M31FXIYGyieIMmT19mzGnxJrP/nA5mBQsZz1QZKPyFdkBr3HcAqG
         gIKTt6QSPSRZHwR8sRR08kz6u08rIQXZMzYhwyWfEUNHX5An6q6fPx7mLBrQcySl0XTb
         wfq39pcL5CPy4ytP7ijY9euYDM2UMwNZYuIVVUM78u4xb2zl0ujDRngL3a925LFbyapU
         ytDNBW+BbmLv4OIFonwqZK/pvDCSPUXDYt0DVy5lv6+0w8VODCnwXtOAOwEHGf9I3dHQ
         yK/w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307662; x=1796912462; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=hSSVKw2lzOvRcRkygehHrrn0L18QyjX4IXDbOHXQjlRyS5t7s+EXTsL6ZvD9AzIkfc
         /ucX64zJNc+9EtJJhg3VAahHvVgz2q2y6JD21hgIyOW07JU4iPX+WjmzLGDTFL5tOZ93
         658q3I95DFk6GxpSNfTvq/bCfMx81n6iMmDm+2oxexdJrbsVJedhU6WsdrzOtWcuM0Hs
         p+S4milZeYMMrqw0N3ttkVJzzM0dF8jAr8EWqZ4ukqeo5t33Cyy3om/hSeGZAzxfOQw2
         TJEpclab3tZ77OpbbJipLgX6VWLkHmKkItPP5naQSAYX9snHpBHmL+3KK1DWjNjGZR4C
         svMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307662; x=1796912462;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PhJeY7SmWPiWhAgVF9S3sYNvV3yjcot1y+3kBpQ/9c8=;
        b=Dgre8UQ2pJMuOtwn+a1oYTdW/pcWklKsmvGHFo0sIptZ28eLhIrcWu8ID9atArTvRB
         2fCmi0fExkeeyNFhGtBNiZPPz3U8X12utT3tP1qBqR5KCIfBEAofii56GhXOilXPcUeJ
         sJMo8eey210tTDy+dv8ZQKWbfFP5yOxL/v4TNmFmQHG4uoxWFI67BYDl6GyyHAw0cGj1
         mw2SbuGDkEK8Ooc0X+4yE/Z3ob6uF9nDzYko1lX6gdNkzzptBRf7hAsbt5cFEuLbvaJi
         W+naTisvpkI7k8qGyZaAzEhm4f5RhkR8/Kcdmxooz9idgFY20lSmlSRDvjNpeRfSELgO
         AcLA==
X-Forwarded-Encrypted: i=1; AL+hErHyVlM353dzevKE1HypU9ysEm0jottLOjxUOtMjYP8crN2MBzpE+xM3GmQEXVzuTH6Rpjl2/emwvike7zb4/Kj5@lists.infradead.org
X-Gm-Message-State: APuU4Z/Y1I9RzTTQTIY3ZSiYHu+Zx3ETnOZrUDb/K1BClmIC2c11xSkX
	Bwx1kkl2PislixHlnihO4eFaKrcvzOfncLKk1CBDIwzvs0P2zxWpNXnDb8aYqcvUfnPnv3nIqXT
	Gjhm+Q1aT00dYDL312ZtefOcEKtZz+Og=
X-Gm-Gg: AZFdTZe4sYkqwFyPOs/EB57XzvMniiA+08hm6m03nOtE3y1r1QwbJ+P7yO+X4nH/k7V
	09bJmxW6aN4AO3pXD2UdKXPPZVsBXM2pj7qYgphBYt8ooWSOtR4odUGWa+vxyeUjW4TWwsSHMm8
	a2sazYIc5ySkDGBotxEgxv/JHGkpi4pZJ65Nv4+jMN1SeC1o6P2/rX9V6jHRH60h4wXXWluxYcJ
	9+9Z89bfc/r3xEZUK3+zFBjd0yFOmy+Hb8eFKwStPlxu3FwvpFOgfoBmManW9DRP2WXGcnNf+oG
	15rFh/zlk2q7ufxA7IsJ3ue1gQv2R2xJwPHC77HaoGZgz3YXNDNdloDPf41tmAUyoZeL9Ra6nKo
	YosSSEM7ANYHejE+0v7xhWQK8nHxkLpmXiQs=
X-Received: by 2002:a05:7022:1583:b0:1b4:fa58:9d3 with SMTP id
 a92af1059eb24-1b5568ac1e3mr44251585c88.24.1796307661494; Thu, 03 Dec 2026
 06:21:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
In-Reply-To: <rc-b1-20261110-vc-184-61b6257957f3@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:20:46 +0100
X-Gm-Features: Aa3M54oXn9uJ6kXFjuqw_5dvLn5wvoF_k-j1qOg3FxYRd7TctB7Jm7FJ-wSKZyo
Message-ID: <CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com>
Subject: Re: [PATCH] PCI: mt7621: Release port reset controls on probe failure
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_062102_922469_15485A5D 
X-CRM114-Status: GOOD (  27.29  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Thanks for your patch.

On Thu, Dec 3, 2026 at 11:42=E2=80=AFAM Yige Jiang <yigejiang86@gmail.com> =
wrote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port and adds the port to pcie->ports. If a later port then fails
> to parse, for instance because its PHY or reset GPIO returns
> -EPROBE_DEFER, mt7621_pcie_probe() returns without putting the reset
> controls of the ports already on the list. A failure of
> mt7621_pcie_register_host() returns without putting them as well.
>
> On the next probe attempt, of_reset_control_get_exclusive() for an
> earlier port finds its reset control still acquired, warns and returns
> -EBUSY. mt7621_pcie_parse_port() only treats -EPROBE_DEFER as fatal, so
> probe continues with an error pointer as that port's reset control, and
> the later assert and deassert calls warn and fail.
>
> Jump to remove_resets in both cases, as the mt7621_pcie_enable_ports()
> failure path already does.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Based on linux-next next-20261109 (630059a5a632).
> Compile-tested: arm64, GCC 14.2.0, W=3D1, CONFIG_PCIE_MT7621=3Dy, COMPILE=
_TEST=3Dy; baseline and patched pcie-mt7621.o, no new warnings.
> No hardware or runtime test was performed.
> Hit when a later root port's PHY or reset GPIO defers (or its DT node is =
malformed) after an earlier port took its reset, or when pci_host_probe() f=
ails.
>
> Independent of Sreeraj S Kurup's "PCI: mt7621: Fix reset control leak on =
PHY initialization failure" (now in linux-next as db7c929526a3), which cove=
rs the mt7621_pcie_init_ports() path; this patch applies on top of it (chec=
ked against next-20261111).
>
>  drivers/pci/controller/pcie-mt7621.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controlle=
r/pcie-mt7621.c
> index 79f973f8a605..2e5f42cbefb0 100644
> --- a/drivers/pci/controller/pcie-mt7621.c
> +++ b/drivers/pci/controller/pcie-mt7621.c
> @@ -495,7 +495,7 @@ static int mt7621_pcie_probe(struct platform_device *=
pdev)
>         err =3D mt7621_pcie_parse_dt(pcie);
>         if (err) {
>                 dev_err(dev, "parsing DT failed\n");
> -               return err;
> +               goto remove_resets;
>         }

This is unlikely to happen. However even that, reset resources are
handled and removed internally on mt7621_pcie_parse_port() on this
path when reset is already got. Thus, this is not needed at all.

>
>         err =3D mt7621_pcie_init_ports(pcie);
> @@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device =
*pdev)
>                 goto remove_resets;
>         }
>
> -       return mt7621_pcie_register_host(bridge);
> +       err =3D mt7621_pcie_register_host(bridge);
> +       if (err)
> +               goto remove_resets;
> +
> +       return 0;

This is correct, though. This calls internally to pci_host_probe() and
if it fails we should properly remove resets.

Can you send v2 with only this change?

>
>  remove_resets:
>         list_for_each_entry(port, &pcie->ports, list)
>
> base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47

Thanks,
   Sergio Paracuellos

