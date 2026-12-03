Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE24B606A690
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 03:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9W/cxeC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hz6xiOij
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=; b=i9W/cxeCngxe/g
	foQLaBof1wo9QXjUm+gqwzEAnPepDhPFFgGlxxzjh3C0VYxKZsEAi1n+SRG0Ckzqz5EgtdqwSkTfr
	c6z2mdPp/vvyhod48yAJOQqMNK++ZBylGoRJNZ/8MT1KlVtW6Wwi442HDnixYLdoXHGh04UCuIPM2
	lK7mSdQdYB6qk+fbSQ9rXz/Tt+fGhP06EXUG5pLTbhzOaoi+mrN6hj6C55SaGsxPm4Ojpzi/OK3B1
	8QCI1lb+AWoQen2LdRJdjJRTZiLFrAIDrCi310xkR3RZEaqjHL8RMgLXfI3STiFPyLKBHoaXIU32Z
	fIwLbuD8n8oU+lqRz0hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx7I-0000000DJ2X-0A2S;
	Thu, 03 Dec 2026 03:04:16 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx7E-0000000DJ2C-3atH
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 03:04:14 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-385c497bf94so3802343eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267052; x=1796871852; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=Hz6xiOijwX1jVI8laVDMYCVoalv5be+to3YJSzF0wJ1Itbjz4f3dH59cHjOMjCVADI
         LpSJbPCVry5crKLutSisX6+EhFRpMwdZ09q/2zxrC7Zp5inwaxZgWgDfzLG5UNLvz1qg
         ouyJ8Op6cyjHD31Tl3z5APrHXJ07Y1KDbwk4mGZqUARPCWIsw0iadMMEFXG5LI0yCbHC
         FLAncOufPCbAbP9UzUARhBdnnfqEpbNoVju6AfFUPwt6GGhLoeyhv7JebjoQUVjDNEKU
         W5a6CIdwHAaJhGnuGLXaujlP2ojan2oS2pLW0Jbyc3T5bjMKJlpxjVw7oq7sqmXjIQSv
         gOSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267052; x=1796871852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XfbIEs6/L+c1NgzUwudamUyTxqMBDTStpvtaU6UBkYI=;
        b=c1s8NwvbKiPl7mLWNoB7N3qj2D2NttC8tvUFJmLusigcoNifNLWT4dAqPi52dPZAjN
         0itXylNaB9o4Utxr2ciub7/ZPLc8xgmBrqg8Go7upaA/o/cAV1X9R7NE5Gy1CuEpqHDE
         Ma8+DNooiR8nBvmheEyYUR469pi65Mk7dGQToedSS6b68WfyacvXTiGqcuXHh++yfus9
         /RrMOnfjLQn0IYlQy8SMUV2SfvUnzr+P3iiGU8sn7A0kfV6J354IwQsEUsfRW+M4S34S
         Xq8J1TiP6zsRa+b7XOlGDfnTXYck7Q11+m8poy78yzGX6X5A5WULgDPV2uHZBPaaiOgx
         OHwg==
X-Forwarded-Encrypted: i=1; AL+hErFdl06dM91q1mvlVBYKNT7RbE34rVAknQNB/f3cNKTv4fp+Etp1HYFGJLYTnp6fbdnuNxVwDcBKREhzgIB755MG@lists.infradead.org
X-Gm-Message-State: APuU4Z8+M22QMA1990l2Uzc9jtJz6aeICWgV+hoRNTkCtYjx1J99FLst
	3Dg4LxVvrd6WanwLFbPhCwFXUkUf0rE7DJdUGTNRLNKG080n9EL4kRlw
X-Gm-Gg: AZFdTZfZQiXS8Pum7nEf/+sc7GR/1H/HSNP9KyntoTqGDOqZAUuCSPNvFn1Xv85LzaW
	DAqzkDxoOBJPa4k7O9LnGMXN+Vtkiof4+TPTPhNIijNKYTw0xq1GSy9D3bQTuWlG6mpuGs8Sv88
	vS9HmIVsxdIbHlgTmlCAet+mmSg5+ameTANFmAKDJ0cyriBVvxfcEOtpbdn88rycnVKUgUEm5Z/
	7d5euKah91kYIsYPYPqolUc7otX5UEhAkvKtc/d6j12z3csMTtREHAWF7b1FSiGa8Fh4uCs+WMw
	r1znIL65M4dUKYV7ip8krNDYkWUdtaaIoPa/8a9z+WVF5xL1fVO4UwJfli3Lh1uBUZmHGwdHaeG
	JiODjKShnnn266A6SNnhPLjW5kVkyPqW+xuUICojlGsqXhjHgjEDAPeTjthEyRVInE5zTkfu7qW
	VnbYlcRiubUjJ3ARe1PIrY6IM439uzDdvDAoOcQbjVXD5GQIDgIn1U1kcKaX/ldEYBUtTXwnAlY
	nmQ5Ic8PXUnHPyPCkMJ7DICibCzqTj26vKm8lqxcWE963liond+3s8q9UiIZM5WECDLviPhjCQ6
	wwSgEOnCBEnllkD8rvVNpFtUYhkt+bZINYyzN2n2KJcLd1TFaYblfps=
X-Received: by 2002:a05:7301:d805:b0:387:4455:b38f with SMTP id 5a478bee46e88-3874455b9b8mr424602eec.32.1796267051577;
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c090:400::5:6099])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm108654618eec.19.2026.12.02.19.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:04:11 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	Norman Herms <dockseed@proton.me>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/3] pinctrl: sunxi: dt: number the IRQ banks from the first one that has IRQs
Date: Thu,  3 Dec 2026 03:03:08 +0000
Message-ID: <20261203030308.17770-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203024338.13729-2-pmazzini@gmail.com>
References: <20261203024338.13729-1-pmazzini@gmail.com> <20261203024338.13729-2-pmazzini@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_190412_924922_ED1B1B18 
X-CRM114-Status: UNSURE (   6.58  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As Sashiko pointed out, this is missing:

Fixes: f5e2cd34b12f ("pinctrl: sunxi: allow reading mux values from DT")
Fixes: 3fa025dfe1e7 ("pinctrl: sunxi: support A733 generation MMIO register layout")

Thanks,
Pablo

