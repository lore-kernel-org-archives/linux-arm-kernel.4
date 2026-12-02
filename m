Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D9D606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 02:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IuLHmQsQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXeGTtdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Content-Transfer-Encoding:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=; b=IuLHmQsQb0ODvR
	G2hFCSKgSZvWNGCM+kyXRK2mQDjf9+U6kTwS1+tMWYF3Eia5h1mbWWL5S0AwYET9BOXwJEzB2WxuZ
	6M7GAp+QdHn+Sf2+IK/MYgI3k4sJv5LOxcbNGGrEjuoj36kjZC7JgV0QFczSSKHttYPhsWsWRr+j4
	BD34jbuCDr/agjwhdqE61eXphH2QYGaa1sm5uDxYX5wKblZLR/fF2gqUHJCfQmVCAaGoP+TgU5n7w
	4/v5Ru1F9FdlTk3hrUTjH8Mt1IrN1g3g7XEzQz8rm/7BySOk3j/uFtCq3XuaTNXPNGt0lKNIQOT6a
	JusbOrVS97hWFaiRlzew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJT-0000000A0uV-1bnw;
	Wed, 02 Dec 2026 02:43:19 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYaJP-0000000A0rH-44bb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 02:43:17 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so128442925e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 18:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179394; x=1796784194; darn=lists.infradead.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=WXeGTtdGbEjfeQxoAOOISN5lBZUCDG1UUqVCI+Zwo7E1UJTvpNaf9Ze88jPWjxlNOT
         HVmAI37BsvArNeqbw/+q6Z+h5HyR1lmgA8ESuF0PYOsbDVEwDowmCStK5FtSy2GLrFUS
         qOld7HPro6cOqsieLh73vH9DUk/y9uPKAwN+b/ZbTK+1c9lBIsmwNTGQKPOfT6996Coy
         8Mi0xTToriQjs0JFtO913jo6rl8RxO17RoJmDpX9v9yYcd2vR4lm19zDlrNuVUlMah2X
         B+a22aUEZZM3grNlGmECAtoS2g5IcX36yD0sEPLPJuopRr6NkrriMF2J3boscb5F4/yV
         w05A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179394; x=1796784194;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=ZIl+3U+X8ci5BMEz+JyNU/QKa0uPiuJOv9kN5Oe+fJ0WWlG6twiOhFt9uatq1DILRP
         kkar7M6nGmaPjtCoXE5baM0p96lp2jCXOVb5UcJOPKu57c2slEsnAusysxxRf7HVWcet
         73EWseRF+5bnL793EbcD3u7M1+T3sH1R+01xacrpfci01hq9zA0kSZ25Ibw6kmqFKhpI
         QWUMcyWCSEzTO0+YGnQf0Mz54C5hNwrb9ICvbB/i4hHe9FT7/rtp8ogNNEwRlrujUrZn
         EcZu7bY5Mg7zOJ7ps+pk2ZEjK37SLnjr19YCoNp1sM3Pf8XQLVrlltvfKhAbPcKsJQ5S
         UyrQ==
X-Forwarded-Encrypted: i=1; AL+hErHiKApNvm45QjOD/IVy4basnRyQpOMnht2pz/ZvesxEh0tCc/aL+z0m7rHHT5BvpW/M/Go1J47ajshfdJuIvOzc@lists.infradead.org
X-Gm-Message-State: APuU4Z92zW/VZokLKah/ATzfpGJR5Y8dtQp+BPXEbJ1NaO3KHy1Q0IV9
	dVXRazl7VgwoFOekeNoApgpzOp59neiNxeuR+faThkh9RtIo2ot4RANL
X-Gm-Gg: AZFdTZfNBfVI/N35+3q8a0zxDXnjKGca2QfLg6ir2m3Vju9jFRMlt5Leua/ERHDrxN6
	ieJ9ZI8ASyDD6Ebe0Y63LzXXfeqDwKsXWckPGMBEEUg6VhsjP5rzgX7bV5/ybdsVnxF69qcaAvW
	UdvM2eTTLTTSccM+TfNTDSCYH4NOVXJbRt0WOWD3sJvm5Itk9l+tFOQgm9SSnwIlHoMl7fS9CPq
	pSdyhxNfw2pMzbM9qICp7TZGvRSy4J7p8v+yS0xZU1zQZmIC2xmqW0Z8Ikc26IQGh5UNLYzgbFQ
	A+kdaU8yLmaul4NNwd1aAltRbY9Aghjgw16jsAOHQMQSpZY5geqkBxlFW6V1nhELvXQc9izHezQ
	bIHKlxkBQFjpO/l1pfTS+z3DIKNUPphA4hY6v3gXZ3BSeAqaazjNL1IG50mJ1utSem35rG3p9Pm
	fF8DQ4kTaT6xiDk+cdHUmpYHl+/gd8o9hz2wciGnLo9TUP89IN48WfBuBt5Yky9THCXloylUc/1
	/umkSH6f506IISlbz2sHMFihkIOGNgUHUoKGqetO590EB9ZrpPI1MqAaYBkwSp4Ed5C+H71YzZj
	iTs8pdph3xWB0ojllItPpdkQklcCy0UdsRdOxMPs+Bltjfvp3w2nnnr30djIk2fNkMKqtfiO7/T
	O5g==
X-Received: by 2002:a05:600c:6219:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bb88816525mr768962195e9.19.1796179393604;
        Tue, 01 Dec 2026 18:43:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1108336465e9.14.2026.12.01.18.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>,
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
 <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
Date: Wed, 02 Dec 2026 05:42:58 +0300
Message-ID: <179617937855.5.11721813140107507027@gmail.com>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_184316_033230_31C067B3 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

Thanks for the review. The Cortina NI has one MAC_ADDR0 register for
octets 0–3 and one MAC_ADDR1 field for octet 4. Each GE port has its own
CONFIG2.mac_addr6 field at 0x18 + 12 * port. The vendor driver describes
the resulting address as the source for generated pause frames and
the address for WoL detection. It programs a separate, full-width
FE AN_BNG_MAC table for ingress destination addresses.

The v6 CPU path classifies ingress by logical source port. Our
five-octet restriction came from programming the shared NI prefix for
hardware pause. I have a candidate that allows independent addresses
using eth_mac_addr() and leaves hardware pause disabled. I'll test
arbitrary addresses on both ports, including RX and TX after changing
just one port, before rerolling.

I've split packet handling out of the NAPI loop and addressed the
declaration order and FE return. I'll keep the ndo_stop callback's
required int signature. It returns zero after teardown.

Thanks,
Fil


