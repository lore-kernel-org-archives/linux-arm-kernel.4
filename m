Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1C560A2618
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wprdZ6Cw;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=JauC40mY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=; b=wprdZ6CwVmwpcJcIh9U/rcN53g
	q9ixefQiJxUfSwGC7YEszv943LOlVhq9u/K9eqZU3BItvWnLK98t+wtd9kBYaUgPoEsZoYJIusEe4
	7Rl22aC3XKPR9n3xGzksQDAi4L1ejFmxpzOXYVpF/km7hDYUHlclYV7oEP58OkavoVFhZyuNoTQo0
	l8NIVqy0d8Wov8KUnL4aANfmpdpiKA67AdA54g4c4y6RH1kIJyevNOG0/pAO9uDttN6IZtt6Llv+9
	jlJ8HavQWtuSvYRum8qc8wqU19C+S9BCc38SLXFxatMIjCvSAmR+678GnxIx2AO3bhO/qOOX5SHJ5
	gTaw/bHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS8-000000009EL-0eWa;
	Thu, 17 Dec 2026 18:43:44 +0000
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS5-000000009D8-0PGw
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:42 +0000
Received: by mail-pf1-x436.google.com with SMTP id d2e1a72fcca58-8dfe501002eso718152b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533020; x=1798137820; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=JauC40mYb4ZpfePDvq9Rb3x17cstdYZZic+oDamTEg8wZG+ajAcMrvFI/SFQK8nLpD
         hd0NG4nBHt5gT2TVi7LS8cvY8F9iFQl89RdXPQUIWBXPVNAH+en7bjkNRw8hgks48zy4
         kIGn/fuoPfhqTPmK1YSeyeS2vxYoUM8h3+HPjyqIJR2NriBDHMVP0PBn7IW37cPJ7V5F
         z2tqsMk1M6+GgOHlVoN/G0fMhx7anh/v+RmYwe6uS0/uXrwbUnXiZK9TK+WKoXRd1Xac
         rc/wUnDPj5wLiA+E2E4lf+Riu2htijwrB9jRKUC2Hi6ZbKrL1gqP0p8CtahVg6qLq+lS
         bazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533020; x=1798137820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzurysbCuROm7NSuB+O4/NR54hyQGqhKIize8lYbzjA=;
        b=dFSZrK/ZPsuriA9mXFScd5y+w7QMHLjUgOznGq2/9QhgKAFZwGTI8uILdhd5PgqMrB
         tMgvTlCAZLZxgIS02jhVxaO+bmohEnkE4EpLdSTAwDmcNsyd0A3xZl/t5cPM/eEeWq0s
         Qi1jlBULzqJXNkR8U532XO43B8aP2TbqMgfPaR9sS9lqJ4Q7Ao+0mnelMB+syBflErl9
         OKHBbfksXH5hvlWzA82o61wnnzalT6y3PpJXry37vmgiDR9bky5VYrF/CM9BvOBnr/SV
         RtEBrq59uL+E3e2SyaGysHlcHXUIfjLlRhjcIWTGFJgtOTn/492t9Wrdpqy1YA5juFel
         sdfA==
X-Forwarded-Encrypted: i=1; AL+hErGsB8ERd1nSf1hkDKljBM+YlotK7fYTXymSQzbNWdkcNFEET2DPIpIVQceZLsNp9V2ayYN4wjfB+TDx+6PWSmFt@lists.infradead.org
X-Gm-Message-State: AB4q+uFQ6N1138/CW7upcamkpJpIT0IUpkiauUs1xwcbLKgAGmg5ywGN
	tTM7Z36BJTK5PG4qLLqXlE8ktrrIZD4yd8pI31LuJbPtgRRZ+q6Nn8LJFjoO+D5apaU=
X-Gm-Gg: AZFdTZd8xz0svtwgYiXQpHOTlm/Fo9yO9A129SdU0S1Tqa7gMFs20IxCmn0i3u5pAEn
	+E6f/oASU6enMQjTEkOZmiMW9YFD04+cdy6mep7ZlmluTrSrQvwfILtFFE/ejXQpUT8a4IQ5sYw
	6YGRAUFLAVODfnXfaEtB0nqVAMGuSk3o2O1CGuhNY8XtofAyG5PrUwlw41juAMKu7M38pQqqLhA
	VF+ESOxZUwbrzt1L2EkW9LMo3i2mf3raH3TIF/RTMxWmZQBnkfhBJOfnVi7EPUyzYFY8OEl7osB
	rV0NEV6eE/i8luLUG9tenmRKsZjTOTvUAMNJFJef8jcSc5BEmELfj2NUa/beAN7FdHmMjJoXVTR
	BFwJXF2RqSF4ns8iT20PAbUq/vuXVRCMbOnRxa1vyR7zk5obrFm4UB/b0VJwNxhlsFZdw1nNKGu
	0S2b0caAF9rMc4zCJEHNYyrwznZWyFBGH7mODOBd31ZzlQ8KgVjbk0zEISC0FYfo7PAQjsDTTTJ
	DUy7ILduWtj8bpfsuoCDOEsSLuYR2oETBeyRlD7ZGyxUNaUXhCZ8QXwqcTxDf7h21yfBe8FF5Hc
	CaUyJ/kAJZArzq8D69WcVbFXgwK4KtLOu2KbHA8mgKwF1nk8ZObc5B5iQAQwMlpcHeelnxtp+Bc
	30F+SWLHytNE=
X-Received: by 2002:a17:90b:1847:b0:3b9:5565:982 with SMTP id 98e67ed59e1d1-3b96fe6826fmr2227714a91.11.1797533019739;
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:39 -0800 (PST)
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
Subject: [PATCH net v2 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Thu, 17 Dec 2026 11:43:17 -0700
Message-ID: <20261217184316.28888-11-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104341_157682_AA8C90E8 
X-CRM114-Status: GOOD (  12.38  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On XDP_TX, xdp_convert_buff_to_frame() copies AF_XDP zero-copy buffs into
new pages. Several drivers leak the copy if it can't be queued (patches 2
and 4-8). Patch 1 fixes a related double free in i40e. Patches 3 and 9
fix the cleanup of XDP frames on Tx rings with an AF_XDP socket.

The ixgbe leak was reproduced on an X520 with unmodified 7.3.4, and is
gone with its patch applied. Patch 9 was tested on an X520. The other
patches are compile-tested only.

ice needs a similar cleanup fix, but also a lock: ndo_xdp_xmit and the NAPI
can use the same ring on different CPUs. ixgbe has that race too, so I will
send those fixes as a separate series. i40e looks to have it as well, but I
don't have the hardware to test a fix.

The icssg leak (patch 8) is separate from the DMA address bug fixed by David
Carlier's patch. They can be applied in any order:
https://lore.kernel.org/all/20260625063121.24746-1-devnexen@gmail.com/

AI assisted (Opus 5.5).

v2:
 - Target net, and Cc the maintainers, whom I missed in v1.
 - Drop the redirect leak fix, as Maciej already posted one (Alexei).
 - Drop the igc leak fix, as Paul Moses already posted one.
 - Split the frag copy out, to be sent after these land (Alexei).
 - Patch 1: new, split out of the i40e leak fix (Sashiko).
 - Patch 8: new, the same leak in icssg.
 - Patch 9: new, the same kind of cleanup bug in ixgbe (also reported by
   Alexei). His ice Rx buffer length bug will be fixed separately.
 - Patch 6 (gve): check the type of the frame, not rx->xsk_pool (Sashiko).

v1: https://lore.kernel.org/all/20261216185622.5655-1-gsmecher@t0.technology/

Graeme Smecher (9):
  i40e: fix double free when mapping an XDP frame fails
  i40e: free the frame copy when XSK zero-copy XDP_TX fails
  i40e: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings
  ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
  igb: free the frame copy when XSK zero-copy XDP_TX fails
  gve: free the frame copy when XSK zero-copy XDP_TX fails
  tsnep: free the frame copy when XSK zero-copy XDP_TX fails
  net: ti: icssg: free the frame copy when XSK zero-copy XDP_TX fails
  ixgbe: fix cleanup of multi-buffer XDP frames on AF_XDP Tx rings

 drivers/net/ethernet/engleder/tsnep_main.c   |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c  | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 71 +++++++++-------
 drivers/net/ethernet/intel/igb/igb_main.c    | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 88 +++++++++++---------
 drivers/net/ethernet/ti/icssg/icssg_common.c |  3 +
 7 files changed, 123 insertions(+), 71 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3


