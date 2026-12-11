Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0C5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 22:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wDFy24MP;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mFOdgoiF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=; b=wDFy24MPgUFY/Yxb2RsOyG/SEc
	bh4/s/Yz5/iusMaTJyr4TVC6/rM6eojW90uQLFVMm4ZPJ1O6bEfWBPaqJHy9TS0dH3HggDwrGuAK5
	e87fEStgIlr/T1WgjSN9vnYrv0eYMoY8DKzq7hhSMPkHW5P8iDRaAVajXGvKX55h1u7qmGdq47msI
	hFoe0BfaAYaDr5VLRb03Ly/CuU7WtBT/l6fWvLC94wCMO5TtBUPW7aHpdQS2JZ55PYYyvsF8LuH13
	EMquLMODH+zd2kBGKKr13s03LPhzQWEd614/mbwME+kj3rHURrcJ6nGvwVFRw3Rxr0MGKOBS3my/R
	gX1SEDoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Jt-000000027ia-0XsT;
	Fri, 11 Dec 2026 22:42:29 +0000
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9Jq-000000027hy-0rTo
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 22:42:27 +0000
Received: by mail-yx1-xb132.google.com with SMTP id 956f58d0204a3-67db89857abso1710233d50.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 14:42:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797028944; cv=none;
        d=google.com; s=arc-20260327;
        b=EGk70ZLJPyFHKd7JPX9lIGI7Cj9gFHCmmxoHYi73cEPM+xLL5G0cILG4l7OOO2WZIF
         5FHeVl665dCn18hHu3EhK9gU7z4QDanC58IqNfEk2yp1D9l2Aut2doSpADHPJ7KV6RYV
         sya0oQ6L0g+5XNgCeO2tHCetcpgTIgAMMSZ3U5CdzgrLUOl34F+alWdzFvuEQw5IZVs+
         rV5hUEPuNroWppBRFfRCic959vRxlT9HE2lbeeafuhmVa565xd1dn8fZ4hVUppUrNvym
         y1EXXdyLFxRDDAq12tWv0dpQ8QTUNlPHipKoHPopaSOM4W1ZRn8TbEHMGJicQwBubEll
         Z69w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        fh=vXN+xOwMGQR5k5jB3FfgD3nsUbtyfQtYeDRRyYiDV0U=;
        b=nmsuwgOkPhEd0aU+/Q3vYnWPvgXv0nv/w2VZaCbTCTDK9rijMW8JZ5tdyBS5HExPE+
         AdyU7zqtXbrM8vpfrc1PPGoTa8ItkiAqwJLaE/h6xTh11KRUGfla17C/8B/MA8ylLw26
         POKtePeKs7Ki8s5WcrA/58ZNg52OylA859tsRAj0DXiRNnGLKkiy4l1DwL3Lss6+PwAR
         S0hjT9fEf96u6AtFSK4GeMVAmgABGQ8Edaz09o/Su65LoRWuqYAFymxkOBzPgLKvybjg
         ubR/1R6j7Y2jIvLwDuXJf0uFrHJ145Ch+Ur0AQ/29DPo/auidLB5u2tGD+H+kEbE3dCI
         U4QQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028944; x=1797633744; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=mFOdgoiF/FnY5O25hW70ko0wOe5Ku/JyfJiZeaTMEi4nZ0bJvNM/PfHJr8oi4rnr7P
         u8k2gtBKXPEE05ZdIdqQ42X1nY9ghE4us53PDisy6shLNhU+KUQdtW9JfER4bzKZDXK8
         WFRFJOPvsRqH1umeFXCRX4IiJUD4ZeiVjj+52ePCeCY+qjhKXZXGx9pmNbNSXLrsxudB
         oAsH2xpG8U+tcaCWYuGpMXr46L3h0+kyashJ/0SYV29g7/g4X1ihoOB51V8lRC8P2SsB
         2rACw/8hC9bCx2hCtXVxRWYa9lTF6dN39tG0XXkuqnM27BfK3MijLsvXCk6KOx+LGrAK
         SpCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028944; x=1797633744;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZlD9uOZhVbctm2RZ8RZlk3OT3bw674knvJV3hB9heDI=;
        b=ugKBw5SBB+NN5vECVGkVejGQQ0orIoY+lpoGNWERE62zDefRnAdGE0hDRgRKKMSdRF
         p20X4y2YhPVu30DBhiyXWiJenkD6CcBbshbN/OpXlNpzXalbq2BIVRCNHW3dXWVOgVCq
         u+aSd3rWMF2k56EdWgG+/qo/1njPV3iWRG918vAgVrvT6xe8NfAY4uWq1FXqSOGKOXdD
         bwF/vBQ18ydsVvsh7eTFQAuTxYEf4fFYpShB3fi7xlFx2ItytIkVNm7vbrS2QWCzEZaf
         AdujSs1R3RSfx2TLhU0TBTNQ6TZi8hthuVlTufWDFJnUhkEFOxcfLjJF+tAjLUsP9AEO
         1cOw==
X-Forwarded-Encrypted: i=1; AL+hErELaRYgwU2AtCliifk+bH6yMrkWtAnRbp0Ka6+LZXhmEylAn8DoYLcj/s33SZucx6D4Px5qOd8jQaS4ytNwRvvi@lists.infradead.org
X-Gm-Message-State: AB4q+uFxhoXrAOoD6VcwYCc2MKGEeUHlgoHnHQpO0ZTvCzztQWMHA2zU
	waSyXy6Gwc2ejtQSuku8Eg4KW6wQN2sYZbJOkeMQZ0N1/WmGgkflr+rfKGieJz+AZSTHqR/mskl
	Dw8BYZl2qRheVDc8y8ZwcBcxtFT6RbB8=
X-Gm-Gg: AZFdTZf61aJxby0oq7ZAclpFPO7wze/YSNgcmw0TsklwzYB5XeLmiOAcSy1uWRpCOBG
	GmiAB2uFxxJ39UlseoWrVtue/irad/4uLiQgWcOGXYpgZWVVzrcJWY6IOFo4u5Cxkaj1hyom2EM
	FyleBlxuWMy3oIHwV8oMJpBkE1RptpreK6k2zwWPDXs4PnD1jKTWYaavU09hhiKVlZMIPntuo60
	esWVyov94PnremKnL0nrc550borDORSmLKXo66pz+lO7q+IJR5p3sLqoFdr9PaWSpeQBCTmBR+F
	y8o5b2ZTrxtgU8iklKjqfFxzQmk9ju8jyxHSIfhyYY+f7WNYNcPyjFFmOph2KaQLkEu9FWq0jDR
	mpkXFkXT/NfOLlZNx78bxn0xmxo0B3ePJGtzaXYwdDE2m7zOF03sV7BK+7GgTJqrb+US1jKw5LC
	LVCbUe9o+/Uek5tq9sH40h5vs13u01Pzkl/YadFUOjjU5/UxzLAE99U3dYX8YmKPz/m1wY+0Qug
	W0pP43eLIVCoYraAxHwQGWf07YLVnuCj3qAqa+t+w==
X-Received: by 2002:a05:690e:4388:b0:677:cb43:4b3a with SMTP id
 956f58d0204a3-680501e6c22mr1195586d50.156.1797028944517; Fri, 11 Dec 2026
 14:42:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 16:42:23 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 14:42:17 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Fri, 11 Dec 2026 14:42:01 -0800
In-Reply-To: <179702839082.3307.10475762083942759217@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <179702839082.3307.10475762083942759217@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 16:42:23 -0600
X-Gm-Features: Aa3M54pWaaJ6EFO8YKqyieEcsl763WxegkM0Y916SH77rD7mUcT941C91aXYfik
Message-ID: <CAKb52UT4dMsD2Vr9UiU0N1LN6j6OdWOkhLfJ0a939xL4foP8Eg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 0/5] net: ethernet: mtk_eth_soc: add
 support for the MT7620A/N frame engine
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Russell King <linux@armlinux.org.uk>, 
	Sean Wang <sean.wang@mediatek.com>, netdev@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
	Alex Guo <alexguo1023@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_144226_524328_479D636E 
X-CRM114-Status: GOOD (  10.47  )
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

Hi,

>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime).

I found both issues by code inspection. I tested the fixes on a ZBT
WE826-T2 (MT7620A) with the board and DSA patches applied. I don't have
a pre-fix runtime trace for either issue.

For 1/5, mtk_poll_rx() used the descriptor's L4-valid bit to set
CHECKSUM_UNNECESSARY even with NETIF_F_RXCSUM cleared. With the patch
applied, I toggled RX checksumming on the conduit using ethtool. In
each mode the UDP socket received all three valid IPv4 datagrams and
none of the three with a bad checksum. That checks delivery. I didn't
trace skb->ip_summed before GRO or observe bad data reaching the socket.

For 2/5, mtk_remove() called mtk_stop() even for a down MAC. For an
up MAC, unregister_netdev() could then call it a second time through
ndo_stop. Each call decrements the shared DMA reference count. With
the switch driver unbound, I unbound and rebound the patched Ethernet
driver with the conduit up, then again with it down. There were no
refcount or phylink warnings. After rebinding the switch, all ten
pings through the WAN port succeeded.

I'll make the distinction explicit in the next revision.

Thanks,
Gleb

