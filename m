Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A004606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DM9/2mTI;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fk/Rs34r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=; b=DM9/2mTIdA5m+y
	eSm/wrO1Mgv/eSJn/PaWtLbke5mtp4fcVzini5B8VsBu3RTIPy4l1rmeKLUXplF6qdB463BxM4S+T
	xL5oyh9MmV4E9BmvWH9CDaCOvGu9DAwRK1xT4uDN4aNqvS+kYU0Lq2boc6pHXisJpgmQagxu7Z80x
	9lXdVcONuQfwrcnjSUAZquh6Cdtlj2TbHGsH85vqxlyMfGu8T2/xBcyr/F+n+IwY28ZqjOd6P/Z5w
	70EEAFx1q2I0jTflIeIWTk5N/FVsEQ1s3flGCSNTRxXKErU4B42qTiLpDiGYTdAOzXn+MBLePzVtF
	w31W2QWWmZ+AmQ1TCL+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeean-00000003cUO-0xrn;
	Fri, 18 Dec 2026 20:30:17 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeaY-00000003cNo-210q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:04 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f554371927so5009715ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625801; x=1798230601; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=fk/Rs34ruyDEjOt+kUJagXjrewIdMQznqCxTSpj5g8O8Fqf2N62lEzVWyj3cIS8Ago
         PzT3COs5U34ZRF9Em742ZulWGXANt/4TULEhyVNXkQ1WBczv9UJf15iw06XvmagRy9XJ
         HB9fGeV0g7kmzjWDHfcFnC7f+7R2dJRX7J7dwrMfBonkTF9D8tc/jWOw3TrzseXZvhkT
         9BKPesWlX5yXi6Rn7G2M6clab/3wY5ImW77bU+PVNxJNb8Q0mlnc7x5/CTiaNfKLni/A
         o0iklDgLKHTgD7kq0ALOOsdUa7n/9Y3bEa08Iszv9yGWIIDOLtbuKffdfJZYlIUC6dGF
         paJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625801; x=1798230601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
        b=xZecnYOg3MCcrdrGOZBvz62Adhkuq28bHq5RtMocHEmr2UcJOMhiIr/wyhF/3VWQsw
         qs2EQtJkWqQX2btqmy8jn44/uGmvMi/aOWF3gxNPT+UABE6SlO6SHt1nORfWZ7vJi/Al
         54t/ppCKca7/Rs8aHxMIdYjnxKloVfp7CAzrf8nCqitH2O1U8/W54ZhLJ5d0K3dqGXu4
         hzBIeTPySSei101l10/HYJ4uarLZe5Otn8Oukp27tI5WBDjH5xCJGWAUbpZvv6SLRslU
         JcAv10EB3Nbopw6xDhViKVH+qFZtT0CkXcBiERIIovCZlAab1bUw/D49lKBf8hBmQG37
         HQGA==
X-Forwarded-Encrypted: i=1; AL+hErEBjNJKekUA5jRy6RRR+9E6eT5S3/5i9sg1wrdvB7yUVtYaNaLOnqMEh2vcDvQ5YghZ1VrCN3DIH2aXsfJhg7Dv@lists.infradead.org
X-Gm-Message-State: AB4q+uGFn2YgQ1BqXW8TeZYgmj0XoF52dHqcaEl+A9Qc1Ffv+vtBn8hK
	MIHRza+eLxKEwOljcuodByG8QS8adNayEG+Bv2cfNL0JP/ta01z93ksoWh8xDLf12Ac=
X-Gm-Gg: AZFdTZeBRQs31gseMdyuncuYs4Ve1SPogbZNEDHBGYD05OWTPn73z0KTKe7VfQwxsr0
	zJ1HedBWLW4+jZR0Pvj/pLKvEHh2pYJmIRMGmCTAHaWcznCtgIWdxV5FAfratj+5d/mhYzTqhEF
	pNhaA9AZIja9WwOk/hPqTqUAMQ85xEuuZNclL3J0zDJPIlnKpBEYKmyzPUXLBUWv39PPL7NmSLO
	xdHys/E9AY1zr3P7siNYYL33p5Ch2dWjF8Ys2rR4j2d0wT8AYItqe2PLT2FnryOZUZtBom2cPEi
	644g1qUHLXwGP27PzAJcg92J6eb5L7/ys95IlWfa+LLHtg1kvEYtO4+PZcIe6D/P4IbFhS/s+GT
	o6zxfc9aI2gx9fIR/dUJGN5HBeeLSq5nrfzZA40WvSa0gfl0zB4viaIks3dM5cHRgAytUloHSgz
	AIPzVQQ4Gqq9JH7YHCTZwvEERuVjSIc8Z/mRfmn6kflAHYIQ++f1iM1ZEDzukFPu1y6qPAympuN
	AMK4frmAeH4/lH6RM4H1OAumnAp9+EKZjBC7fkpkH7ahimXSkNCgR6DLZ2Z0S8ebmBK2ov/M+gN
	0aeWw//zxP5X5/5AZzNA38bQwYMqRuw7zU7moi9uNNrfFKVBwPOFwv9/VF52XTodWddRPbK7NeD
	q+95oqEAiLSeRrA==
X-Received: by 2002:a17:903:354b:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f5808abfefmr6662225ad.22.1797625801513;
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:01 -0800 (PST)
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
Subject: [PATCH net v3 1/9] i40e: fix double free when mapping an XDP frame fails
Date: Fri, 18 Dec 2026 13:29:55 -0700
Message-ID: <20261218202953.3275-12-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123002_531530_0C000BA8 
X-CRM114-Status: GOOD (  10.24  )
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b0..ce56fb32bcb9e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3


