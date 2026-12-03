Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55D4606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 15:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KHipb4yd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRFAoUk+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=; b=KHipb4ydSVjgs1
	ZG1lGbcLyfheTjcH8A6n1Npq+Vp8rINZQ1nnOTkLBCNrfsNqn7i/2m8EEWNCfHe5NZYV9aeHwwt7s
	+kpQTEEecpTkSJnE6o9W3zuou7snPp3xubvH6w8Kd7h49go+m5MvhFI32VuKGXBdScfQNO0BQllic
	Qf346z+72Ix8TNDi/TPk0o2tmf/JaqOhnKJ0FcTgAfHoVfzbAajO31VDByMf+Ds2XQe80B0jAVgsX
	YaglMmdJLdZJzq9ZEM7xzh1+kTPVGO/V+xllvxHWH4L7e+lo01HEeg2OZBfU4ExOlvMSEW7fwdo6H
	jz6iNYcb0jyIZLB7pRuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8DH-0000000F1yi-3nZv;
	Thu, 03 Dec 2026 14:55:11 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8DE-0000000F1xb-0aNJ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 14:55:09 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1a2af4c8d00so5840668c88.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 06:55:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796309707; cv=none;
        d=google.com; s=arc-20260327;
        b=moL0m4tz3cqGQnSV2fMznnI4JzSUjp6hi5Fgy7jreWNAnctGJ1Vvp5hKRe1Lwx5A5c
         WLVI5irh/hAkHGb+6g3ZrNrHHaacCLiJ4CNbw8m6WzM/Ts4W9Nndqdxj71eZjyHPC//1
         nX6JgiVWgK1exsNgFFsjsudeD/rmZFS4CAESwoi3cCp1ToG6etdW6W3Ly+S42s1weapD
         geZUm/CQpgaJ7kHBfssx5ibdcLmialJBbeMFQuuJ+pNMumwi9zskI7K1bpZBqlnqBWrX
         gUhuYfvO1/cY76pA2Getz9bYpVRaOcHvr36ff0j39XAyNm44KH+rw25AgDyIp4anSWn8
         l5pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        fh=V+BetxBUqI2tp5VYlFBL4KSsvB1hdQ0dCUnXWWY0kKg=;
        b=iohlbnSzLLJeBhOvjWBwcvKcSwFnTPR3I2vpO0h4qhiehf1LYa74Vbi2L1xycuzke0
         arVvMHNEznJdmC7XvD/FcssDwsSdLigUh9W1/9zPek9hCMjL6KvGIrqlOPbZju81JfWE
         kUYiwGu4FB8hK/WE9tAQXfObFxPNrgwTKGqFDHkJTKlEhH2mjaOWtKIlqthxuXfg2zIK
         MnMupJfIbQRFkpSe3Ykg1ofReVaHylThDmFbn51DObuLM0rwlfE1QIbX95Bg8Tmt9Wmk
         PEeplWxF6f5pja4MBYwK+0s/y1PYmZ9WAHj5E8ACJrWRjhx8i4VRolrQE2t+fkPM9W6+
         rJLw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309707; x=1796914507; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=dRFAoUk+Dqn8nh81ibhmffc68crXYGsRIffRPQuvaLH2JzlcyP4nZPVc4gaDfjk/cI
         C2/3a1jK17ft3UzE5JQzX7cZxrWMOLYSJf3j086Ynli9PWZVi3Ir30C2/nmCUVuBbuse
         WGhzLJHYJcrB5A5m7Fjjn+0+WZ0omF2dWekmXOlWTusxOUPajj8NtIpNDne7bXdMdzI8
         bhEH7+VtQGyW5hSdayL69AABKDZQe00WcQrYQNZTbTX0kOGPNxZ//xzeDd2OIN+bHLDg
         8Hy4hsbqWr7DDQ3QqGInq3YvHvsbi06Ifc/GGKqnht3Es6Zc/6kARMqZd80X02iiRPzx
         Lmiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309707; x=1796914507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QIcIlG8vkbQN4/BN/kK5zImgSSd5AGkbYk9rSnzEuQ=;
        b=rVS9njuYUOUQhHrrt38CJzJ0RhKNDZ1UVduhQQgMpgXx2DOFahkv9zVYh2DoyyuM1H
         tK+E0u9EwgzuOiHKnzY7SGvDOVmrttBgMWipc13+uGC2pDvQEhGRaY5xPOpuTJ4pqp6w
         +Z4yNQGFfE8RhjGWMaMryVW7ja/26vzYrDv+GVvTP49T7gtwui1AJLsiSbSHaKvgkPSH
         MA8vuUa8TEbN4s6RSuWm6bL3Kqp9SferS56Nboe62LkyxzoUBTxz3h70908p9xhFaenU
         XGgWHw2PsXK2j7tTQzJGtMzlzQmYAahg4gl2x+WBKxA/PNOw75hEpnrQc4Gu9oage2YH
         y+lw==
X-Forwarded-Encrypted: i=1; AL+hErGgIG9gYgn2yDlGXH1GWzryFA9ubxq0MHEYbrur1zvouuNbU2KEl8LNNevjbD310HaHvWmveizmHRpLUcRMc2/N@lists.infradead.org
X-Gm-Message-State: APuU4Z8AphjmoPsMCypCkatLy21YkheocYQhmJiBM13RDYbrZVtLCPFa
	gEGwZuuW8ZmG19CV0pIU2qdzc4DTBUDYtHM7DW5RO4OooEjuAa9y6Rh43xMlFvRkM1N4lUxZUSn
	lTbZCbs1hQNDiNvoPUppbbTIgmES7kUo=
X-Gm-Gg: AZFdTZdgQ7NVEd0SVak/gkEPSbTVikGIRPVL2qzCs/LOMxQbsoo7z9tMqJ0l7m91XC3
	qY5ic+46E8BoGpbyQ6QknundInWVltQWpwyxOsq8UFH6zgofGo2D78+rSARGpQvT8zNycWqg2zE
	NpW3f6n6Du6PnjWukbfUCpdUcH2r75YzuYlj2CXO98/lyiDjGmw5bFYga/7KvOIH6/NxmLSv3gC
	OOu0MJV/YAjrN5YiCqU0n6LqOnTwQ7UQRE3kvOFNjOnjLz1Oz0GJ4OO05VHSV4C7BXLoTW8Kj6j
	1AqrF//Jxn9UE7qBwed5qWK8dJ/PC2g9QPKosvLbNFN39IeloQlfIpRUK2f1M7ohQfnLiNrbBcS
	Y7zIWMjiCqZrsxb+7D5SNfybN7Cc23SFFig==
X-Received: by 2002:a05:701b:42c4:20b0:1ac:9ecb:acee with SMTP id
 a92af1059eb24-1b55feaa3femr40883815c88.39.1796309707112; Thu, 03 Dec 2026
 06:55:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
In-Reply-To: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
From: Sergio Paracuellos <sergio.paracuellos@gmail.com>
Date: Thu, 3 Dec 2026 15:54:51 +0100
X-Gm-Features: Aa3M54oKbBSDqWxpyjG57z-JrSyYfgAvx0rXIqHLKMO1wzL5P6yZxfy8plr7FIs
Message-ID: <CAMhs-H-nt1tGZPqmPLvWzJoEjxkwc8Yz8Y9aPJ5QoDFg0wu+PQ@mail.gmail.com>
Subject: Re: [PATCH v2] PCI: mt7621: Release port reset controls on host
 registration failure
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
X-CRM114-CacheID: sfid-20261203_065508_181120_CC7FC0B3 
X-CRM114-Status: GOOD (  14.92  )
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

On Thu, Dec 3, 2026 at 3:51=E2=80=AFPM Yige Jiang <yigejiang86@gmail.com> w=
rote:
>
> mt7621_pcie_parse_port() takes an exclusive reset control for each
> root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
> error from mt7621_pcie_register_host() without releasing the reset
> controls for the ports on pcie->ports. A subsequent probe can then
> fail to acquire those controls.
>
> Use the existing remove_resets path on host registration failure to
> release the controls and return the original error.
>
> Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controll=
er driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> Changes in v2:
> - Drop the change to the device tree parsing error path, as requested
>   by Sergio Paracuellos.
>
> v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.co=
m/
> Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFa=
R50eqS_UxAkw@mail.gmail.com/
>
>  drivers/pci/controller/pcie-mt7621.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Sergio Paracuellos <sergio.paracuellos@gmail.com>

Thanks,
    Sergio Paracuellos

