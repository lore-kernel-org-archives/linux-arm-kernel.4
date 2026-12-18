Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BE6606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 17:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g4Jx6+bF;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxQFsLNB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=; b=g4Jx6+bF0LuA7w
	YVdXiI8CNdPKXbRksLjs9jgoFxYCS17vwHV0fkpBNcjPx76eCL0zzIC8rmPnxhKDqxiKcK1gfLFgS
	W/vZw0ICH8Ti6ISoDH99jVkvkLkYTh5inmbF2hhe3s3fsZ2xo8BZOTgUk5ZvfLQt3S5faYP4VHbPf
	pcUZ7bPy3efYoh76CwF6vLSMh48qR6M/HNa9M0gOw2R9ftyjG7NYK/CQ5SGvmE00E37LOZm59zosX
	DMkPhw8VVggYz2Xn7eBdWwXoEnHFPDt1EVpGcnj3xW2XU52+TV84FxTR6uPZgZLShiihyY/X3v7H+
	0o2mCNIAK/EZnAsjl6RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebSK-00000003FKN-0lME;
	Fri, 18 Dec 2026 17:09:20 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xebSH-00000003FIV-08O7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 17:09:19 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f52b18e736so14523895ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 09:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797613755; cv=none;
        d=google.com; s=arc-20260327;
        b=Ox2bzUplEfVUlcmr7jPapdYOSQchZd64xFwGjhKH1eE5kWsNugpRMFNFTe52WkcYF2
         0dDrkWt6g8QTFLVp+anoo2H4hhGGtBUbTc+FHq2bU5YxKW5R+IvvUeCxJqTOqGgDsN/N
         ktOeXdxIndKu+6Ug0TEP4a9GhwU9l1usTkC8C9I3/02yjN19SVYx5dtafYbzaTVt7NSS
         hHS8BU7gwkj9XRKLm33D5k5wp59912o8aiK+1QL3x3UdpxtkEtPbzRWvuM8V0DtHzc6x
         NcRfYC/TnnEBziliwGFioywuo6hxlP8BH3e6ZcMB8HJ0zlncDHh2X8YqrKrSQgfGo/SK
         jKMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        fh=CeTsCJvMEWE92D+qFvC+vAv4MYVst5sn/i8/M7BLAHI=;
        b=P7rmGcRRtFRMtlG5OM4Q4741BFrs25cZbRixyENbo73O+dz3YhWx668LoYKL5dXqfJ
         9xBd62ZRhDGzql4XfdokPuJbB3Gpc0iZU/n0188ADDR6ydGy7aEibdxgwaBAi/RLk681
         h51084jtex4K9yI1BpW6vpJhFxkMbYEXsk3BfjB6cYpTLYtiXb0PUc4kZvJCw7998YBc
         lnLM3EFDpN48c5j6dBwFHjitYHG1yX9hPPs7R1zy1vilIziGcGb+QktgA6Xw6jtp7uAo
         DtNg+C6HesxGEPiufK9mK2Ffxyy5mBB3mx1en98GhpXJp10feG01XCmn6/BstBNRNn2p
         eeNg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613755; x=1798218555; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=lxQFsLNBGWQfd/p0If4ATgrmxYMsj5f8689W4nksBBQe1aKE+vUyoGToJ/z08pgNrc
         xCPEFgBlvT8TodMrz4yK/x6EV3klrYFD5C4OjrOeczcfyacnosWdvrT6HtJl99aBTDOT
         jp+VUCc7+aQHYt28D4Rzp7Hcub3wHe3B4GZWInQ3atD5Y4CRNknY+Uu7lXXD9X2CDugV
         Wr1+CVCFDieeIjFYN7I9bT7cWm5iPKnU9hOltHcVf+A7x+8mQNRrMUgo19Vcx3mHo3hO
         BeFkA9R++zrYhdOvArndzczR9GnzmQgIZdI1D8PrQPBJc7E1C/zNOqOrrV0YKcXJD0La
         /NjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613755; x=1798218555;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llIJ3KkO+3x7Zjd9M5g+Q1qRBr94RZTnGefU3yK4/8o=;
        b=Kc03vryKcwoH6TFGTKVDhw1OfCP3WeinF+JMAfdUEjlCDmuWsR4rdK2em/SaGanKcj
         wzBLtStwfEWtJ1hhOrkzqKMvdPn3SFRiFJf4wl+DE1JYVWxMFN7yTT3IhMFbgI2Vtm1E
         MdBxMFqJkUqTSLu5Vgnrp4U39d2lTinBh1vMc3IEVl6vLnEBVPpXoPRDTd+r6+4Gz9eo
         UVk60z/Xq9B+DMIMqw0g1SYB3WRliXabX+3Pm/wxCazF9KQbKsVyk7K2h3rOYwASTYPp
         vLN2TdArH//v9a3aamWaZkLTvXy6CoR/IRlVCsWCRO4VFaYVjVtPlQ30CBcg9yxfzX4F
         stMQ==
X-Forwarded-Encrypted: i=1; AL+hErEPqyxUJqU7QPV9Lq6YOFk0ojhCTHOiAEuevEu0PFQ/h48x43FEZkFAHCsYv0FZ+NhzWFo/OjARORxt565Ds/Ho@lists.infradead.org
X-Gm-Message-State: AB4q+uHu4VOrRCNn2b64Zwr5WvmNK1UmMDV99UjFKzDlsuq0bOWVVTVy
	QLhHj/hC8dlEM/gsqLI7fawSO0qi0KkNbUXE86ofTeVdvbPMWPkXnsjFeQLlBpTQzQK7GHTM959
	cLtp/oQWjXEtTLtJ5JwwRhUsO4DuwCgw=
X-Gm-Gg: AZFdTZcKSDNBDYfZu1Sn+iG9MGI1VHZ/POtll53LS2qt533pug+KWOUuac7Y+/fognK
	0RCjs9QFCu0SDpBqn24VbOJ0xnALG87mcm7p5ntYKuAsyKzZCNorXpmHNEG1xguQNyVgv1R0Zn7
	ZM8v+5lRoTisShrC4Izj5u/RJ92YK80bLX2ZCP85PzIzENDjmOjjcMSg7eS5GOJbgIkYhyCn8Iu
	ldSVGHhHNr9KmXOGGtAYmYFkuECFExpsx5+T4O/WFVlHAXQBsOMb3mzthkvgpLRSrXT/2zK/ZRd
	BRgwhrN75FLeR/YEiii7lgiUtPcoQ9AyJFsYXkaNo1LTsGYjUttih3cc+x7Jhd+7ThK8ojdDuIQ
	0m27UyqehVCdQSRAEOxmGmV1iodNMMXXSvV4O+eYNa/Ji1P8806AhQJzvhChlzcMTvLxTKmm9SF
	HeI+C152k9nZXMTiKUbli7LmqnKWFciIvCxB6wKDLEaOwtq+uFY7k2oxNakuE+Hsi+hE0y+dM=
X-Received: by 2002:a17:903:2a8e:b0:2f0:45a7:5d10 with SMTP id
 d9443c01a7336-2f548897a44mr54228685ad.8.1797613755399; Fri, 18 Dec 2026
 09:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218100350.1485761-1-stefano.r@variscite.com> <ayVVE-caCJdOhiLk@SMW015318>
In-Reply-To: <ayVVE-caCJdOhiLk@SMW015318>
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
Date: Fri, 18 Dec 2026 18:08:58 +0100
X-Gm-Features: Aa3M54oNpRpOsTz5wFpQxjir3dWqkHBzpm6AZDG-LBfhBmEY9q2JnEa6F9Y8ZdM
Message-ID: <CAK+owogFSL_JbW=-YuEfF+XWbALa8EV+XbUOfOyRL-595cQwZA@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset
 GPIO polarity
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	natasha.k@variscite.com, Stefano Radaelli <stefano.r@variscite.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_090918_544558_A9F90DA4 
X-CRM114-Status: UNSURE (   8.84  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 4:45=E2=80=AFPM Frank Li <Frank.li@oss.nxp.com> wro=
te:

>
> Is it critical for v7.5?
>
> Frank
>

Hi Frank,

Yes, please. This fixes a regression introduced in v7.4 by
commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing").

Without this fix, the TPM is held in reset and fails to probe,
making it completely unusable on the DART-MX95 with the Sonata
carrier board.

Thanks,
Stefano

