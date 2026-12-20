Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3042E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 10:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hOwx1IYc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkIP3RR4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=; b=hOwx1IYczKBw6w
	yoAAegZIlM7+T344qXsc4P+PlyAVjdm/Vc5/y5gPy1e5PCnfPuuHOfGNOcmZQjRzT9dQJ24Csf2OP
	1VrGPasmMffZZ5+rK79/7hcL/djGRIjrFKWYO4eFG0Uh+x+UQzYRJaB5ifAmeJsMQWP5I0P3/LoNa
	g3w77wgkno1iY185Z3L4HcTsbGdcJATHhlqGcUTsvPMEvEGDxMHo8cs9+qSIHQp7oU8raj+MN7G2a
	gsk1F2L9Ypek1O+OzHFF21ucwF+8PaoR27ywAKeqap9VFGd8YtzG14AkUnGI+uAIO0pPdevzfLuvJ
	eXD0wahVPivTWTepEX4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZO-000000065ZV-3arV;
	Sun, 20 Dec 2026 10:55:15 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEZG-000000065Wo-3FRy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 10:55:08 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so25680115e9.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 02:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764105; x=1798368905; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=TkIP3RR4i6aJVarkwBe+ThRJ5un/RyO007BvEEZo1kUo8y17BegnXOCAFBTXKcIJVt
         ARaw2UbBAKtZWQAa6LwXGcTlANUIe+3wktAAtxwoLr13OG/RxpEpxgETXLAybw3Ojzz/
         aQOs6TXKwW0oMeX27PWS4fqhbH7C59Qh6UjixI7j0SsC/WRrHECTPDO6mRAoolzKNoyy
         JGGDodecw4NcJiGeNbOl6FPW63HZ2MgcwIKTqbM6Pwq3gC4HCCo7Z9/U6hARk5Ddyoxq
         eSiaFs805XcJfhzx3xU5PCt2EzhUPG1eVoSchxB55fG6NW1dBZz81paPvPBmJ+xaEUW4
         gS/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764105; x=1798368905;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RGfuvl0zbpuuK7xQNEtxyX/N7G5nndK+d1olT14clFc=;
        b=JlNLySPGMoGUg7wGw8d8rE9y8CyGLCgQ/gPlEqxoL8BNdAElyGKu+7Y0YzSICYjQ1I
         s2pinB7sl0Ai00DdghZaGukEvn11A4D3wg9crkON9RcWmeEsTehMa1UsQHrGr5Pn4BHw
         XR1K56O2f5aom5eeInqV4LR/cqtfzHH//sBOcviHZKAK65tmxDPbxXdql/5JjmpuMeft
         JiOMp/yS43Fhk3OCx5ksSHewQRtvkvFV5CzJpql8AAv3cFBu1jXhxwaYniJqeHddRVdV
         d1rzyzhXh2gyE/jhh+8dKvQ++fvSDry0iatCdEasISPwyZEVINNYfgPrrlIgv6whlCsi
         /2TQ==
X-Forwarded-Encrypted: i=1; AL+hErHa1SfUW5jf+j0Ma4+RdPhY2NF6m4M0D5O/GS30oSmTZMefG4CerCIBD9ckyq+AztkVs/PBV1omCGaFaMbGwIC1@lists.infradead.org
X-Gm-Message-State: AB4q+uHsZ983LTGPx7AEWLmUyMrbUN0UZx8rVeUxH+7vYagZB6yfSjsg
	w8FbqEMuu0H4r5kJu99Z0wBIu2kD8/6aZzIVbfLq2n3XLNiGzQr9FNxh
X-Gm-Gg: AZFdTZdoLJGjbFi3bMzIaFZ4LZhC/kIG8DQ6sk6/RWanuwhT6fjQFxzGJgOn9p6XG2i
	/PJVLB9aonz4VBLTdlekQZC+89LDsc5RiwOF0lrChj7TFPpYyP4XUqdNjAApKpPAS5B5Jpq6WDH
	rmqjK8buWUaW2Va31qx1+2ZxbGbzVPHso1f5TB1Fg3njaccFULRp3+Mq1unxDmeml6lI5iH7673
	9JHRksixP4dlSBVm0ZWbNcWyjC5/uugoBHeGNbitES8b7mvUbHfhD/qr2l8oF/2Ip6aiWb9P41T
	/ssQ3HOurZT8pKBPz+6xcNA15no4f7nPIQt20iFtGNtduOWBqK9eqqt6un7aNXvI5Rm4edxpDx+
	vRGJkpvRmjo7ekMEhVHnC5/m3isG7bDPkrbu5gN1lR5idDsGFpGQheJ60P2uDz9RTLiVKyNngkc
	UQN1YkhrE5sh6jDoV4vhjlzCG3xyWVTATSDjIhEUnwhA/SMIsk9qlWXn/ljYK8r9nxuCctwWbVm
	n3UJxjgNfVMoqgXIPArK2iecbf6amyFyKG/HavxAdfVLlZxLVHffyir9jnEaqFnK4SMWbnNuhA4
	7V0nF6ShFdeosoY+jojsmucGelIGvNjOXUXQpPZZMAdbutVdx/pXcSmgkGkVkLVJHJ8JLljxUg=
	=
X-Received: by 2002:a05:600c:3e83:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bdb28a93d2mr62372015e9.9.1797764104703;
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm9618668f8f.8.2026.12.20.02.55.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:55:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v3 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 11:55:00 +0100
Message-ID: <20261220105501.3650171-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
References: <20261220105501.3650171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_025506_817734_5710D64C 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

can_flush_echo_skb() frees all the echo skbs and counts them as
dropped. Only the CAN core uses it now.

Export it, so a driver can use it too. The next user is the sun4i_can
driver: on suspend, it drops the frame still waiting in its TX buffer.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..382ca332b51b1 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0


