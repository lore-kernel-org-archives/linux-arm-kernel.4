Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5217D606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rtn5EJAK;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=WJPq7m/7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=; b=rtn5EJAKwetnUIBCNAqazyYWC2
	vq0Pkz8Qv9+QtaSULogLdlhsc/x0m5nfjMmp8Kr1HAjZfI6yFRtaRaAsm5iji0hhpSF3R9jJyf10o
	UI9TG1AXnpdxIsIHleil+31zS59xrV7RbstksshJ5tU/iIlHrSWd4AFmAIqNjddQIvyIjTrj3rewT
	RSvwyo5h9tvLprau4IYB0/BW9EQJlGffPq1xZsDI46fJFP1IWQG2ku5hASHsW6r+U+76cbqD4aqTU
	LZ3ZUU/d0r9Z3v260n2qKaP34vAFnMuVNSpyeQ47x3j/SUmImDWLINcBsgNdG+KQmJEgswGu6m37A
	Pkriumag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeab-00000003cOc-0LtW;
	Fri, 18 Dec 2026 20:30:05 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeaX-00000003cNI-3a7F
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:03 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f0213202fdso12389605ad.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625800; x=1798230600; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=WJPq7m/7jdeKHjr6e5RiqyES5KuhUMt4KXK+tKvWeBYOIWXMi2L1u8gkQm2EdGqPow
         xx6GIuLVYW3b6TY/6M4n2GlkfrGK4ITrGJgds9upQjrmPM2LiP4CcbvcIVaX0XgOpGj+
         quBUb04d+0jXbEPNrOZn4FxdsKpFAK2Bt2ULtzNQmiRlXI9cRN0WGjPLD1RvPUzeBdGj
         SwY7fp+EmfRsWuj6wwSqGshgnulJecX+FX9VT/1URwlAYi+++STYGPKjGSZZBYffWcEU
         qtO1sCqqA0X4ajH4OXX+8BejRYheoeDfXOV+QlysLXUOV4waM7zQRSErEpOiJG/tqKvk
         r52g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625800; x=1798230600;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0bZtZuCn3qH0E69L7f4tXb5F4LWRCafaoMHpwaXEN4=;
        b=harL6o6BRS4ABcwbw4O7/WLW0sFgf1y2+P1zMdNN8/+R3/4O5KhPDlhUcmoRrsGoKt
         lPP4HXHpuxc3MljkJCjhVvCiZzlGHaIGfWX7KThjmvULZfcd0RWe78zPSyzytsmWcsf/
         GI5oni1N+BIVjwItC+bDhvSDnwfX+WSOYxqiRW7qyCDhH/3yXuFcpxIynQF3vYuPOiyL
         YxfHfKSqhITI0gaH4cptCe8yJewoEXF6AbMBqc5uVKI03BL//Qiwvb73DNG6QoUe5YbT
         cq6n9dan2lUb32vcluVAlSBRIEw9ROOcQovia2x4LKEkZ4eZaLTSBNzPNRWQ8kirHRL+
         cClA==
X-Forwarded-Encrypted: i=1; AL+hErH4RXHENLDOQRbEPfrbXSJumwiXSgqDUtGdx3qkRqEj6PCg9iP0H3dC2GsWnEg0M+v3ZyXEBLlWfgJDKVNKwuRT@lists.infradead.org
X-Gm-Message-State: AB4q+uEej9hQ5D/xmSqd8tS3QQV87PEs59Kxpy7M4khHNyhSDEWua1Xz
	wBK//IE1Id+Ot1GtPi/i7KuleAiiQwBls5bXki/KXwx87Qa3dFQTYcU9xFOKiI9yweQ=
X-Gm-Gg: AZFdTZcpO/EW7Em8K69zom4UjoT7vhrGoyOYKBI1Bml/isp4RWYaAZzhia2QfQm6NqL
	8dskvcERhVsN4nPVc8AnfF0rwHMy7qwpu+vum3dDOemC99otbI6HGRhry10A2pXllFJZqQeH3xW
	BWbVPEpF4sJdzdJXcNlQrzY71F0agu807/VDvujDh7vaw96RakGpzpurZ46mVSwel8+vyoKunUp
	UcoSXalb/K1VRbWcOVuCa9wUZoGr8TotHMt88JMmu2VrBWE7KdOafCZ0Fo/UzFxzgJl7jyTJLfU
	zRQHMh+ylWMdF2bnblGonTyKm19yn0zEVbSTUJXT3AqbX3uSwr+Gab5G95wSWsSZBoVgMPFh0Nr
	ya87ybDGZgqVFvV2ST8IzoMAyhrOH/DxnwAdi7t+OjJI/uR/UIs5naYhYWus3upAF4mLZT+YISM
	QaIqW/QkcvbH8mbptqZzLcObt+t5Ik92Hioi3KIqqyuSkbDv86tFN9YETbkjubcuSGHUmc6cexA
	P8N0DpqZw3GEHc6vdSuT8zfjqp8VS/Zc6wN/D+fUm9u3kFVr7OdopW/eyDFAn+co+pjyMFoXFxZ
	p/P04zJK8waX+N1mFn+PZJZGyNUIZcSyyZYypkloD80k2TrKNoj/vLZQCWotTI4mutA2uhGOmbA
	V1fBQQbYK3NHAYg==
X-Received: by 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f548a2ed5fmr66789155ad.24.1797625800334;
        Fri, 18 Dec 2026 12:30:00 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.29.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:29:59 -0800 (PST)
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
Subject: [PATCH net v3 0/9] xsk: fix leaks and Tx cleanup with zero-copy XDP_TX
Date: Fri, 18 Dec 2026 13:29:54 -0700
Message-ID: <20261218202953.3275-11-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123001_954547_4FD3B320 
X-CRM114-Status: GOOD (  13.54  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

v3:
 - Patch 3: fix the kernel-doc of the return value (netdev CI).
 - Patch 9: publish next_to_use with release semantics, so the cleanup
   sees next_to_watch of frames sent from another CPU, and clear
   next_to_watch when a frame is done (Sashiko).
 - Cc Lorenzo, Ankit, Jordan and Philippe, whom I missed in v2.
 - Add Aleksandr's Reviewed-by to patches 1, 2 and 7.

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

v2: https://lore.kernel.org/all/20261217184316.28888-11-gsmecher@t0.technology/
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

 drivers/net/ethernet/engleder/tsnep_main.c    |  4 +
 drivers/net/ethernet/google/gve/gve_rx_dqo.c  |  4 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c   | 12 ++-
 drivers/net/ethernet/intel/i40e/i40e_xsk.c    | 71 ++++++++------
 drivers/net/ethernet/intel/igb/igb_main.c     | 12 ++-
 drivers/net/ethernet/intel/ixgbe/ixgbe_main.c |  3 +-
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c  | 93 +++++++++++--------
 drivers/net/ethernet/ti/icssg/icssg_common.c  |  3 +
 8 files changed, 129 insertions(+), 73 deletions(-)


base-commit: 484e57d2728ce26614e362891e2567e84245eab3
-- 
2.47.3


