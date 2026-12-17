Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C681606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyxAkXpc;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BZklsW0m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=; b=HyxAkXpc7KnVLT
	7eA5xrzi59/zDDIPjDLzo/Er5YFJ7vDfqNmsgJVi5E/2lMUliGNBZlGCKCEfzDOh6250UuN4cSSE0
	c0qcFlbjmfFt8rdLH7VSa/Vauabkc0u7WyDSCu8Sd113MZ6AHLlyOW0LoGjR1Aeq7linhtKRqH/xJ
	gfpl2fiqgGiSGaGHUkgN1R4xGlCeFZ6MiLl/Bmewf9aHhtWpvnyeBjbS2i2LiRVnbh7Pfkz7QURGk
	jrCpGSR8d4js31D9H/+qelAHEvsIaiEjMhM+e0C4wV6hN94mMfcFwhaY5a9rlYmokDiYIDsAWQPhH
	XmUAbeQJAz6AZEpyzvqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009K8-3avp;
	Thu, 17 Dec 2026 18:43:52 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSA-000000009Fs-34LF
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:48 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so546518a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533026; x=1798137826; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=BZklsW0m471NgRfWCxvkXwkWjJ3Ggx6AIV7Y0KRHfIN6AU5ezNJbxxK3y5MewTK7In
         Xepmztn0cTzI0XOHSOz6HR/RZG3Ll5+TIeI93HvUq9uMltvVR2OJy1SyZNDyqX7mAHVd
         FHeM/gnXaPBj31mvy29Gxh7alQuizwxIeajUPGhnTHqljG+iiS5X8SIDeEIM1H1LaEWo
         S+O+UwgvB3chSDqACdgom1hbLyiartZg6yKOqzp1xeXVTyeeOGbqHUX2igHivGwMO+s7
         YViAFzziTVam/AFOu02bqnEXu5waV/JNz+oaae0oFYLXHG1bf5cDKaUWqNGeMF3P7vFC
         sYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEZ2SEx+wsDRXWBhGrNyd0yfKZ82Nu8jxyj8agHq624=;
        b=w9MlxFHOKdfzhUUSZDtYd5TSHUqfHrkiCT22pGKM5DadEwDLYUwyT4jWWjFD47+YLY
         f+Ao/ksxvbqnzEwi2fxrktjJ0Itb52to4RSW8jvQFOf9kaThPQoDnKXVsABU65WEXZSL
         kVMFAF3+Ok5pl5FophtJPgB7jA3+wE3r60VFeRk82Vb+X0Ivqnz1MlUDCfNDeaezGm25
         KbkgL3rcrXWIA6c7p8imNQzGLvXFaL6mHjrh62t+e8zeSUrnqr+hhgRlZhFsxQ39mG2X
         jL8Sttdi7zEY8NynWa5CxPELdJyw9ZEiplKVsm7wvSG35ZRvc7aKCwBtF7GtuSuvxCdv
         MHlQ==
X-Forwarded-Encrypted: i=1; AL+hErHYCppPbQqunwdP0HJ+Z1iMEymZ7mmvYQUhJmu7y8eVEL460bORJ5pqM3mN6ISGogay8XaOAGvinJGzMEWE2s8o@lists.infradead.org
X-Gm-Message-State: AB4q+uGuEVWJlHWkgxF0NbM1owfCSytMbVcIqvFRwQNsmKl9p+lMqxPK
	CPwUIG6KQ9+rGI7tkeU0oO7+84LsiHsJ/pAFRM4V2o8y1zaLADnftpFdngtUBR5d4lg=
X-Gm-Gg: AZFdTZekE35/S1I1ZHWfeH4blKiBKjl4RtwlqfdKpMOIk41GBC3LalZHfbrPUcR8hco
	wwdaa77dfmt2X7Ao1XocAfuww5pjiM8bzZ1SZrFptxyVVZAMKPz3dMzjN4P0OLSv4R/ZSjw3q4W
	a5hH//hjFmCBTv36TENRZsyn4Nd0+SLcSdx7S7RCQ6ryvvhDzjAqkmxRzgCW6hU/OWx/aJiNk4Z
	PZdyxe+v+CY/I4qpIjFYyz3BYJ+YFxTXV58Nm/ST4BDaDUgOnc4cYTZ4j+qaFStTvkDOCHp+OaL
	FF2aTZwpfAkwTYOFe1plI3PF82AYkVnq3zG3AT+Q4qy3XeShO9skyhIqQHk7gFhCz/72ud+iwS6
	AkqLLC7tLojxHnWpG+yP8iIlX00+XefuSzRKa2ag4LxN3v4mn585E1iRtHkzW7HA7QI4R5xx8av
	tgxa8eeILar9IcSmD33mDup6TkwedUkGmzGuAzZWXUU4ZBNH6+bLB6T7lbz/jW04/Ga8Dt7SrTr
	ledp24dPXWIw3NaXjG//MNorDKSto/qv6HhjhPXEPmVoO+M/R0A6RjuNzcA22PpPOPChn88VBP9
	w518QNMJH2wyVU5MYZMxvECphxbJisWDywYkyM9ep5xsMvpH+CoSgAQFQ6WCZ0V0Kjeel1RXe43
	htXEum/RePkk=
X-Received: by 2002:a17:90b:4fd2:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b96f59b011mr2803936a91.6.1797533025739;
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:45 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	Daniel Borkmann <daniel@iogearbox.net>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	intel-wired-lan@lists.osuosl.org,
	Joshua Washington <joshwash@google.com>,
	Harshitha Ramamurthy <hramamurthy@google.com>,
	Gerhard Engleder <gerhard@engleder-embedded.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Dima Ruinskiy <dima.ruinskiy@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Jeroen de Borst <jeroendb@google.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Praveen Kaligineedi <pkaligineedi@google.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	Meghana Malladi <m-malladi@ti.com>,
	David Carlier <devnexen@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 5/9] igb: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:22 -0700
Message-ID: <20261217184316.28888-16-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104346_785582_EC1648C9 
X-CRM114-Status: GOOD (  13.89  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If there is no Tx ring, or
igb_xmit_xdp_ring() fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/igb/igb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethernet/intel/igb/igb_main.c
index 131df3e09ba1..b6ccb8b9d88d 100644
--- a/drivers/net/ethernet/intel/igb/igb_main.c
+++ b/drivers/net/ethernet/intel/igb/igb_main.c
@@ -2955,6 +2955,7 @@ static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
 
 int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
 	int cpu = smp_processor_id();
 	struct igb_ring *tx_ring;
@@ -2969,8 +2970,10 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	 */
 	tx_ring = igb_xdp_is_enabled(adapter) ?
 		igb_xdp_tx_queue_mapping(adapter) : NULL;
-	if (unlikely(!tx_ring))
-		return IGB_XDP_CONSUMED;
+	if (unlikely(!tx_ring)) {
+		ret = IGB_XDP_CONSUMED;
+		goto out;
+	}
 
 	nq = txring_txq(tx_ring);
 	__netif_tx_lock(nq, cpu);
@@ -2979,6 +2982,11 @@ int igb_xdp_xmit_back(struct igb_adapter *adapter, struct xdp_buff *xdp)
 	ret = igb_xmit_xdp_ring(adapter, tx_ring, xdpf);
 	__netif_tx_unlock(nq);
 
+out:
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == IGB_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
 	return ret;
 }
 
-- 
2.47.3


