Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 149EF606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w1Do+Uig;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=cNk/q45n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=; b=w1Do+UigiGYNUI
	cjQ+1uMfEHFlS/h1BjtoXPFcgXTwJ/yaYHPATWgKo3RjNxCy6EWldsAFdIfqRJ1PpuyhMU7lVLrAp
	5NlBlqRU0+ZaxR8DPl1SeQfvpnz8tJcgC3Ju5LP92jMNCVDhBJalV+LS/mTx8dfXl9lVN0X64lnSV
	vDICS6nWF2p4jN3n9YspjOzXfBw8oYs0ivtEo5Mdt1BQ9H76WXcO7vR9h1J8S3abeRnXRE0gEZfDo
	lB0mTFeVD16r7HZXFzyjljii8xzEtGaDM6BtJAMF0s1fMvGeO/N955EKr3W5j/Z3ETSfF7MRdnpP0
	yuBB6klarCehC24bR6rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSG-000000009JC-1X9q;
	Thu, 17 Dec 2026 18:43:52 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGS6-000000009Dq-46HS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:44 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3b439e37813so629449a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533022; x=1798137822; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=cNk/q45nreM98WN0FW8x6L9JRstMyNomzt9qaoBVcA76FhUaSLn70pUqUcMRpP+vqq
         C895K6698iXDWgGt5phH2AIE4Z5wy3B5kp/GDgvqn/2m8DFumIfLESgvew10WcBHLSoQ
         CJQNKlg1NFoHxYoEwcja+wrL2L+WTy0CRwLMZZOy4kiBAtgE2Y4XnXW2VG6WItN44vkN
         uAlaRPJsmRP6+71Abfqdtxzh8FMmfAOnvNeXEgImIFHXRdvV8gsATXXA63PuxPEcwkyl
         aivTAFOMNB/nTex/bCWIrH2Xi6QxkT3XUbAiW3mSfl4Juovc8tCLaTOroBVXUPa9nrwW
         0VXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533022; x=1798137822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
        b=X3+yOXRZpGfYQk2wYQiFGJJjwyO0hVFK1KCV0FMhaGxntKLVUwX0Bjm1S1wtdjntVG
         SU05jTOhmx6Mv//MfkuDVEQxHMiztiYR+sEFC2eGVLMcEzGhepyImAfvPc1ZhdHLesCE
         J+sRjLUMV3skRbVmDB+MuyyTQX+nOQHePeL5VdiYq38Bugg8cTJ8S3tbemC8xCDXY6xP
         /3+IcSlQxdjEf/s712AK03g1MT8M7lFMQLn9AWDg7eCDS4zvhT6brdoxe8FXo8h1aQM8
         04wLis1ZxmaHSnXztlp/jH46+XGn8l4OyUX7jCvdE1pZI91lpqoqyTuJ3sLSlj+iFGWe
         fgFA==
X-Forwarded-Encrypted: i=1; AL+hErF09C0ZEr1GhRfmcjMztKjx0W89aXwCTdgdGuhfnwZ4IJidApCE3Mli8ZZIb1HDvIzZtMn5FSse0mCK/90uKVp+@lists.infradead.org
X-Gm-Message-State: AB4q+uH4hLp1YZRCH7QUnWhKGKLCRfaadb+824o7L8COEDL6ayKuWi7I
	SaVijyrNnu1LpG2n8gkaIIuq9hLVGblq/R6Ptccdh6I51jhArFH8rcr94R+/2Ix+vuk=
X-Gm-Gg: AZFdTZdilwnqH8dKvysh37UqOyL3ZUwHT7e8MLgCdl2HwErrvb+fKRFSsnGq92PzC+8
	KPxdxE4IeNhFuB/Wk1JOUJNjbUaDiD+T+tqXJJtNzYYIGEgU4anjETl2M/Mvw0j5Vj+PpJZP5n+
	6tNot3FEEuIgRbA0218zVe48ZkGBcAlJynSoqDGbgOjOa5NZQjs2WO1poOSabzP/qBjMIsF0AcO
	ZhsvMjtTROzkQ/pT2A4SQkeTOM8VFmZ0BzZxc5AR2+VS16Jt6ZyIhpk0ICM5a4AQ1foR/bj1NeO
	ih1zFL3SzGLr+yGm0TMshOKWXXeHSUQ0lKJfnFVpqQ4okCqw9zcoJ2ww5AVQfzuULL+2+qKheEN
	APvUXskAGtTFSboAr+FD/9bcfHd7pLv4eEK0ewZQEpfELC3Hls+zd2Y7cqbuLgAqxL84k2SB68f
	jeys26t9XaA71X32gr1mykHyphA2K4MhNHF0Z2ylp/Az/Fg9J0nXCOQSS/eaughVg67jxUBuUiF
	YK5tx3xrrevK6/aa78ZpMR/CnDF80PUXSqRwfnNmm/fC7LEYy9I1YdwVY2JyDwQ8TTy/cwwn6tz
	P8LL6aTpdz869A3j8J3Y6SRKSP2fIfOLxX7IJSZn1XhWN5oIn8P8aXi0uQxUjM01GCBWS6dC0iu
	5fQv8kvoefC7r
X-Received: by 2002:a17:90b:1fd0:b0:3b9:732a:576f with SMTP id 98e67ed59e1d1-3b97465778fmr1694685a91.17.1797533022107;
        Thu, 17 Dec 2026 10:43:42 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:41 -0800 (PST)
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
Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:19 -0700
Message-ID: <20261217184316.28888-13-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104343_016053_88E76DEB 
X-CRM114-Status: GOOD (  13.45  )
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
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9..2a51fd482033 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3


