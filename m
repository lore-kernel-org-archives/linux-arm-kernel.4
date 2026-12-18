Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61110606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CmG7BxnI;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Z/P+aTR0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=; b=CmG7BxnIcW2H5N
	91UE1pIhUQ6/rCB1T5AfIRNwKTBpewapEVAvBctcwwEKaf1YO2L+nLExT46cSmtB8ko8RomOpZoyj
	jf3Zp4KQV4/x72i3ryLE5VdtFaGYomq4dkBj4rFzwcyIuxpwPwUSL4crVquXcDb2aczC/EuLM+Sn9
	Qmwf3ejFZ7jWOTQOnMapY1+8sk+5OxFdCz0nlUE4aCz8KR/USsi5XpV2IZl8lVBkpIS2JptVTylhm
	oFpJ788/ojiuRpd/O8qhuN2zmTqCIcx/Aa3XFXNHuAnKNvIQ4pRvHcdxQhb9IqWHSBGFwhxZku4bN
	STzy+IzMAuPVx/BNBD0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeao-00000003cWf-2zOx;
	Fri, 18 Dec 2026 20:30:18 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeae-00000003cPw-3k6H
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:13 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f5675d6bc8so11642605ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625808; x=1798230608; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=Z/P+aTR0/K8hhBD92SII2HSty+oLqk5VSVIVnXE8DX2VzO8VZfz2iE5zKGQ7ceFXTz
         2mQGnFo9PmhPoNVQTzvEvEapQY87usCXK2pURY+vlox7LcCMT1U0pGSwicgFGRmyrg0t
         bY3thTpnrvZedtM+p0pXGL+nUsy0GgzSvD2zTsOzLuWzwKsKcu/ajLGkOCC9YdNVgjFg
         uYr8zAsV7ekqa8ag/zN6m34my1Q6N4pZuAR0fkAg1XK25cgrQo8f/+vE8fh00ubZfS1n
         owCWWBg23oqCrzhQozLDZW+ZMitfAFN47Vt+J3ff18Gw9QfksSTbZyzGWQKst4dymcyZ
         srjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625808; x=1798230608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XLsKRBH45k9Y5GOXcq2LuU5SZN/B252WsaCs4oRzL90=;
        b=ykfFi6UbwL5ghHf3Nf8YW2SPZRs6FlB/8AwxzPC51rRAXX2nyf9ndVkbzsKOxM/bHx
         KEt3pmtZQvzKHv/5lb+XazPy7mospCn1nHtsXTZ1LS/D3EO7/waeGqmsAZSLDHs3SLhC
         HsEKCpzQ+8s2l2xc2KUqJCrmeh1Kt3XAIdJhgVgRPZlQs33dBh9K9x7PUUnPvbSNDIud
         Q5hbZHF+Cd1ZHLrnRmmtmITBLIxA4fmPDhycXUSYW9FsM9y4Rci86ON0kgpL7NdnkHzC
         N/P0h+K+oYMkQ2y7mWD/YkhBDNDK1cd+NAgJTVScZEDEct/5HvBBwpt2UlfstkohFBqj
         dBKg==
X-Forwarded-Encrypted: i=1; AL+hErE43R217/kvoCFDIcLlZDTlrsA1OC5wmnEIdF9DO6FvNcYVzADnmbSMNPl2FanZ/8Rpve/Lal4/4YLRvcJJ+tCF@lists.infradead.org
X-Gm-Message-State: AB4q+uELQSShOvuHP+xBZQ120w9oS/j098mw3HW1yLLjoIoAEBW2LBR7
	giEXA386Gdm42SCJEm3J3/oHNG5/LPZ3mDV8AF2ePick1ec/ts2RGsCqX7dru5tCdiU=
X-Gm-Gg: AZFdTZdpwFvIOuxDCfjn3tLp9dRpYE2fFgByPz55/nutCbr5f+GDWkuT4gnDuC5tL77
	0x8jeQlh8cjsNKNu5H6tRe+xExYWfY4sRVhiYUAt70wfXOsNKBBXZ4RcdlkwF2Im4IjX0lEh0GD
	7SXWhRYoV/K99RGnMCNzlQ+PMEJ7lWsokB8ckpzLsRUQiP+q/ATL8VdSrHjQ2qQgKquyTiVGm/l
	O3r7GQy40SyAqNBIAD8YaJl8CYTqPUbvxUsOSF3HjsMFWyP22yKrqKAdU7alJGUC8RTetN4RHOu
	5BW6wAHL0NGiR+wR7GNoU4epGw6uurbgtUhfrZjmoD0KxohlLVboxh/r7lfoQoJHLYrXjvW9XK2
	qOd3JfFOiI3yTB7ZNRcIJuRlvbiGTw+K19Ulwn/PzXUaeXseTo87CR/ctE0c1grHo9r/tSlFmlY
	eGsyta09KMgIVANypxO4jQ7g8Io7J90ksSfQwuSnaAatITNk3E7r3PEFdhkaB5WXVktmmFZci1d
	7dAK+yR3b9teXNyw/kSHWUL7ozeBfTh+XUdkzVMcnjHgqUX8jPVZNxA0DQsANFMGuhPMEji1uaQ
	NoZDVfk+QW8tMOPofor2gpCedufzXWD0w8JvhMJeAltepFhYzdaHSkkqIC5R7zWVKTwU8M3rmhQ
	qpGDEtqKp+CyBhFS4Y2bBVIdE7ngMfr04ymc=
X-Received: by 2002:a17:903:3884:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f54926f11cmr57116835ad.61.1797625807792;
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:07 -0800 (PST)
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
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ankit Garg <nktgrg@google.com>,
	Jordan Rhee <jordanrhee@google.com>,
	Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 6/9] gve: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:00 -0700
Message-ID: <20261218202953.3275-17-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123010_048358_F52F37E0 
X-CRM114-Status: GOOD (  10.75  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If gve_xdp_xmit_one_dqo() then fails, the
copy is leaked. Free it.

Compile-tested only.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba39b0..d40aa660325ea 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,10 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(err) && xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.47.3


