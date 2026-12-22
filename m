Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBED1606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QPBRmmsn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPWxGrEk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=; b=QPBRmmsn/wHjkS
	8JJPrIK8fA5JOhouviClpWTrDf4lxSS3JCyosl21cmmjHM7YDWgsO/K0Bw6Z9GoI5GxiJm+A0XoS2
	w9fsZcg4O8dD8LyT1YAMoGIRGHb8JlHAYF+HE3uz8HLuT+lBQQY7/si3eentp7HHMbrAoD4PQHUvn
	r05/s+FMwANsb44mey4bTfdwJvA/vWEtTVA7FD94KeHy54gMLSF9SGhuFiVDsmkEEF+BsJYpakIzd
	oC+LZMU9HU27QdZ5+j+AXQNvvpsroAROGEcybwkLo3POml7z5c2Z9GLB4UNxQ+uKNeltPGN1778Kv
	2+EyUc1+/L8dH9n1yIsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz0b-0000000AcpM-1vBl;
	Tue, 22 Dec 2026 12:30:25 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz0Z-0000000Acow-2ojJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:30:24 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c59da68672dso121649466b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942622; x=1798547422; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=rPWxGrEktWV0q/NwBIKmr0suMbi5OdpZURMNgRfVyKc0WDo7uN5qYjDn10/QRIThDp
         a7H0Zf/Y2s4O4Uv5p1NpGjfkhVMR0V5MJLOlLtkPictNqFOOcPPDJkfq7BHzTiFIOCpI
         aeAv5oIkHLFG+cWFpGaZPABAg+t4f+T657QwD/1BAjIPPAgfRF6k5wulXxpdIcKSbtid
         13rsrRFCdmNXDoD8+74rdhZlHTGQBnPz0O/PccW1wz7Bhrzz8CEnP/R23LRcODtYqu/p
         VazPcXPi4b0uZOAGGts0xjtPT0youTRdn06NxoxgR2utUcbEyGUQsQwBy+v3ti+Bp4B/
         gUDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942622; x=1798547422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vBFdPOlf6nem1BAz/C8ssLJJXgtz5FjyhnVi9MJ7JA=;
        b=jjOiYBPaHcvgfcsTMu1xkm7zk151HQOG0ca55UbYpi5tdWmgOxLcwIGVVBDjqwiIur
         +W40Ahm5qDJEz1ws3XOYwZ5NC3i7lGbeQWAw7vlt62rRREl+PCyKQUAEysqbEWELWxPE
         tOx5BfOlWgHfziMlyRMe5U0bGeJRuTPEu927OLjTunbeix+2pWFu27ipTAGIPQCT5ecI
         0/GoJnjInwzGb9tqPVxUJRDWi81nv/9LXJAMS3cmRUqZeywkOhKO/neXXv3vTrd4u5wZ
         Xc/cERWpxM3rxDiR3AJIgNBbE9eF4bc21ZOYHb2B/TaWwO6fPgZD2OkMRGXGcJMYgb+c
         dtGg==
X-Forwarded-Encrypted: i=1; AL+hErHMiifrgLJAyuCJDKRefS+w96tvm5AFlx/HhbW6ywoUe4xW39Bn4gGoZHLv96zY2ALfo1RuhHz09SlSB5gxZQP5@lists.infradead.org
X-Gm-Message-State: AB4q+uEeSk31d6q17PxTTLrgBw+rZnqccOAzDLBhItfWfI3AZSEczjTF
	Zdc4odSTC90M0qIEe0BQAM5dgn9yXurGgIQ6oxahBLySFAXoWcngsP+e
X-Gm-Gg: AZFdTZeEs7Jh0/1a3FyGBc6LIR4wpMj54EFZCrJEUPHhxJxLbcXEujcjTF5Ny7BNYpQ
	PIJNP/hX5sPCEYpq9IKxum558zaFr0611sVYWw4LE/iGdHkWqk0S7Y31/uhBPo/xe1LkqC/dr90
	iTXhDiZSMU19r2TfSM2mEZBOx+xZPg4xKKWsizQYEgYP3bP1iHCmcX5xCvQQPMDZysy9yOwkM41
	XCGn4ek1vRV2GvJI7/fergxQqM4DyT3MLMFVA/fu4XfreIvuT1qjb/Z04QFnF8g2kxFcshP/ma+
	XHFIUAi7KS8XNscoAf6/y/FSXdLKci3D36UlAiwFOw1vmTZW/1gK2fx4YiinYD8bxD92TTXtcN3
	UA6cgPTtGQurf3z2KdO6BsFfXmtohizyK8vT292X9fPcfMBKVfoiH+NbglWLpXmsB2eE/eQD5ol
	MmcuGdxO17jQg/KbsmVNOwDGEZrUfVpOaAd8hIOFBgVFOXXs1aVZDTNzi+PeQ4m5768A678dJes
	0jfN9ePId5JxWXo31Dcw+KD1pdSEOLVAo7zPr85kd6lJyb4r4Y6TyIO/iLKaabf9eDzzMCMUy9k
	ZZnPo2Lxg5fMDUyKvpy/2IV0k6GESq1g0Pa7Cf4LIu8zIAQgpYCk4fLrREGmcg==
X-Received: by 2002:a17:907:94d5:b0:c33:923b:ad51 with SMTP id a640c23a62f3a-c59ea934c87mr119638166b.45.1797942621596;
        Tue, 22 Dec 2026 04:30:21 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ca89sm242218466b.68.2026.12.22.04.30.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:30:20 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 13:30:18 +0100
Message-Id: <20261222123018.594250-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261215074111.741074-1-ghahramani.navid@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043023_745909_29157208 
X-CRM114-Status: GOOD (  32.85  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Navid,

Thanks a lot for the review, the tests and the fix.

On Tue, Dec 15, 2026 at 07:41, Navid Ghahremani wrote:
> With the AP as a port of br-lan the stations send to br-lan's address,
> which is in the table, and your patches work as they are. I guess that
> is how you tested.

Yes, I tested with the AP in br-lan.  I'll fold your fix into patch 4
with your Co-developed-by and Signed-off-by.

> Towards the client it saves nothing I can measure: delivering from the
> ring to the AP seems to cost about what the software flowtable costs

My numbers were against the CPU path without a flowtable, I'll add the
software flowtable to the comparison.  In that direction the CPU still
does the whole WiFi transmit, and it runs in the NAPI poll of the ring,
so I would expect it all on the CPU that takes the ring interrupt.  That
may be the load you see on CPU0, but I have not measured it.

> in hw mode TCP from the client had 25 retransmissions in 15 s with one
> stream and 100 with four, against none in sw mode.

I have not measured retransmissions yet, I'll look at it on my side.  If
you run it again, does tx_busy in wlan_state go up?  That counts frames
dropped because the ring was full.  It was 0 in my runs.

> I think the reference has to be taken inside the RCU section, and
> netdev_hold() with a tracker would be nicer than dev_hold().

You are right, I'll do both.  I'll also refuse an interface that is
already being unregistered, or it could be bound after the notifier has
run.

> Maybe the WLAN part should get its own Kconfig symbol that depends on
> CFG80211 and NETFILTER_INGRESS, with stubs when it is off.

Agreed, I'll do that.

> The marker in skb->cb[40].

Agreed, I'll look for a way to do it without bytes in the cb.  My first
idea is to deliver those frames with netif_receive_skb_core() from the
poll, with a per-CPU flag that the hook checks.  I have not tried it
yet.

> It only checks that 20 bytes are there, not that ihl is at least 5 and
> that the whole header is inside the frame.

Will fix.

> Is there a bit in the descriptor that says which layout it is?

Not that I know of.  In my test about 100000 injected frames came back
and all of them parsed.  I'll count the two offsets separately, and if 2
never shows up I'll drop it and the guessing with it.

> Two small ones in zx_eth_rx().

Will fix both, the constant and the dma_rmb().

> a small hash table would do later.

OK, I'll leave that for later.

> did you ever see a tagged frame go through the ring?

No, I have not tested VLANs on the WiFi side.  The hook needs one more
check there: the stack removes the tag before the ingress hook runs, so
a tagged frame with the same addresses and ports as an offloaded flow
would be injected without its tag.  I'll make the hook skip frames with
a tag.

> When you have a version on top of the new series I will test it again
> on my unit.

Thanks, I'll rebase it when your series is out.

Agustin

