Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05B0606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWeH0Owv;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=TMZ3tVjX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=; b=BWeH0OwvCiudXk
	Uh7ROdJ++KABUrgMxJGgGtZM/DA/icicF31e8GSSNT0E5RX79kR87XVcqusbRMHVdUp4MmY/21H10
	5zzPgMhOmNv1LXsubxjzrRIylvbzNtxAaf6U7k7wYOXCY1pJUr7WxzSVZ36GSih6s6m3bWNDRu9tj
	zxOcRghDYryKoZPEpzSWQ3isHT1lVwlEtaHhsxFH7ScJd6xRDvoc7W/3Y4fuA9FVKIqnH66ZPeBQ9
	HjTpsC3CfRJBW3Z+h+yKyVIH/0Rgaqhm9+pV7weg6dCSyB/R/NuF4lHKo32uGJpICJSUNfbubxumb
	+d2PtoCqiYklc1eDT3sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009Jq-2rVJ;
	Thu, 17 Dec 2026 18:43:52 +0000
Received: from mail-pg1-x52c.google.com ([2607:f8b0:4864:20::52c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS9-000000009F2-2EWN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:46 +0000
Received: by mail-pg1-x52c.google.com with SMTP id 41be03b00d2f7-ce1a8387e58so1010628a12.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533024; x=1798137824; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=TMZ3tVjX+pJWXwkeuhXiDl1MoCzLUJLfQ9eodQ1x174U+cE/UvtWU3JJADgtTgA6vc
         lsK1YvUjiXMZN5diEoWQFZuMnC6FN/28LlZ9//vymrIomYEyATHSeBRnsUQNv3DT+zTY
         aCI+P8nIvJyLyptXf4TxmwXJBfdF/dJL4mnyibHDE2730siV1F506107l5Ubud6bRb2w
         TKuOvJSPmWwDLqrYMxROQq4QKqMew8BvQjAYwsa78/rY98sa9u8AAVcW9PeiQGopMiLC
         qsSTvW2NRI+R9Glu3hs2llu05ffAPpqHyA8JwVBfa1lugIt03OK8ZLH9ewKw1LaVduOj
         WfAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533024; x=1798137824;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
        b=FOHrPdB1/tLhG44QXIthX3PrDLbznbkUiDKql6FPoCdUEqEEeiUJ4wW3Yy6SO3/ZxW
         H8W75O13LL3N6irrrvksMNAqcMx74eJvCA0R2023PSWz4YaU4XrULZy6OYfp4CkS9cil
         ZvLaFXWIvVK8UKw4VdItKbdh8NA+Mkl1NiFdCU+XiOHr8pgj23lxStbzfZWVIyMsQn9Y
         MNxsjBRaH14LCbA/Ld5a+Wen+kN16Fzq7T/Eo9BzOy12nkfcmef2f54URp5Rg4g4F/il
         r8LDgwXlhxlfCaAgZGoPaxDLwjrPRU9YEPuRUnUSeNUiTAthRaWSCFKQKkRQief+taGt
         jM2A==
X-Forwarded-Encrypted: i=1; AL+hErH1nRB/i/X0vTTKg4xuaIKKFwRDlGpnf2CunF28br8I5ev0MS/iTr9LTOQB1O6cFnMB9pNyCUPxgvPO3sRzJUNm@lists.infradead.org
X-Gm-Message-State: AB4q+uFctmzTmpZVbLO4Wt7EqEXjlKjBZCE/3s1smYyXyYp3bKtjs0dB
	eQRYjfPfUHzEb7SPSXpg4IUH5TB6UXQoE2MG/uPy0bC8L+ZBXe+Wiv8n3AxcXVdnXsq9SP0nbvC
	I21pQI8NIaQ==
X-Gm-Gg: AZFdTZc/GYPKTDJtZPDYaaERG+zaIvBE53AIaREtQrVg/EX7oz1+IFJ1L7rA3/hosor
	nAvLdgrL4r29ZKEzoXsrDynNfH3ml28ywFEtu+9ulKpyRRGmLzGdSydPzW2r0JaGhOhBdgVCw9z
	sBlFa8zxiWos2jZl9+XFeBqdiA/0z4pzMtsr5kE50w7dbXYRUxTRwhsEOQANXfT2sLDEfHmRSdr
	66I8zFhgv2QjskWHtYu+b2EJAyuUDstVLv5yy7TDO/FmUaR8LrO7F5BjA99bb942d9iIgjmCr0K
	u05hZooH7F/8cmkxEcUPh5IQ5Ee5z6Mm9pmR/xd4DaIN4+6hXVR16cCb0aUbcK893TqPVrSA6y8
	N4HSMrbV7rmSbftrIMCxBZzVxlFoBWtOA4Rv0RU9ImmnVYzFQTLjIHbYzTAJq5lphuujxjGWgDm
	S9clHadUC8HX7oTBmRkxLi+r5CBJSmouTuJkyY4Hc1aYQIfl2vF2BAsNaQswrIeU5/JfHWmtiBl
	E3212pNDxqUJeRJwgnufWh5MvrRMjHLAFOFJUInYhNLInVriZFbVtBClPIHZVerCPBY5iajgqw2
	Z5vsZ30B4Bv+J2Y9qf84MU2m0MR2PTi0Jj84H/eMBfKw/I1XABv72zd13QXwHSHxQV5/lvT7u4z
	68vRFNV/ytag=
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id 98e67ed59e1d1-3b96ff96affmr1863554a91.30.1797533024504;
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:44 -0800 (PST)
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
Subject: [PATCH net v2 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:21 -0700
Message-ID: <20261217184316.28888-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104345_578318_03A25FC9 
X-CRM114-Status: GOOD (  12.02  )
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
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1..37ca74862331 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3


