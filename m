Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA0E606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:44:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MCE4EpRN;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=ZRUHaxhF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=; b=MCE4EpRNbOdvyK
	1k/6g/lhSzR53r9+2T/EwIBnrI7Il/dmrLTpMXBQUxtfV8PuGsgB9bYCNQLa4RXK7dSoQCCNVmrGG
	F/DnrplqRxCcAT/Yuij4H5NdXxXWB4QVscUhkw0oP/pzGnkaI/+ZMYL8C+UbQdO/3dw4kXYXfkJYe
	P1ioRpi4slGj9ts/HmF4wpEPgL8FNAoZYN0YblGwm0SqsXHyfnNVZ3ipcxyqcjBYO5x2VJjE8CNAn
	K8xdOQokD7gtN2vL5Oew8nyIjNXB3sYOBnyrZXoElmSBvRBDe8WShwvGEDyZV+85xkmo9AJpACsFr
	Oehf6gfijnuhsu/+PILg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSH-000000009LD-1SCf;
	Thu, 17 Dec 2026 18:43:53 +0000
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGSD-000000009HA-1PT0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:43:50 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so734424a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797533028; x=1798137828; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=ZRUHaxhF5w6BmVw8IWjDZjQ8iZ37cYo2Hnqmjuu+wQMZeBlYP2jVvdt1btCOCeT+/I
         8YIEMJHXkEHylWixuctiLfW+lEup4+dw39CtoH5iwjHwDBCdvOdYz9seatlxUaNhsQgA
         HzpwETqu7h2Lhdou9cUT8VROAloMtoiANH8JXvM27Tdat/CgWkF72f1M+3AzTtFh75Wj
         59vybWOt7XBEPbVtGp82f8/3TDfTOz/JQVJiQV1CU5Gv698Il/2bhNt3oyrql+DFCJwm
         iCxHN5TDrEDi8odf1hOGKyto2Z3rvFa64yQ90h3PWoR28G0zrfZqgWbJU3uAVTWFPLYz
         LMnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533028; x=1798137828;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtJiskHrzJCERmPlNGNB9/eV6h623kdTp28u8TAH8NI=;
        b=T+LSxFF5a6Czfx/jcXjfUFkE+xkob8B9fe1dTWViO5lSnFEZUaNMMqUoOH8IPTYB0R
         1QpMFA4ZY7nzs/bEYrQEcdBvLuJvbiZn5FoIftb6nnP+3dYDFjlCIvZXPQOf4ydEjHVr
         STtVEgv1q/x6jV6QrWTOxtCrKJWaByt8KPD4v6orNvK/IXbeieq8AHCjHaBofsqNFiG+
         lrOEcAlGOTl5FVTtvxl7TkyW4vNGVI7D78I/3dBPTXcVRW1NyX+9ED945RtSfQ71J84g
         RwtIfN03kRG+6Vp/Z4xFSfT5biHBcs8PIvzWz65M81tg91taW7OGgrY+8ZkB6iqr8wIn
         KOmg==
X-Forwarded-Encrypted: i=1; AL+hErHioOegZQEB4Zonw8vAD94Znhe99F1PnYTTkfvf8mfqjgqdlYYMSyjJLjV+DzUyE72l5xtaz1ALJqy4OdsxwqcD@lists.infradead.org
X-Gm-Message-State: AB4q+uFph6zYYsQpngW2zievnJSpo7lPAxmiNWXa0BJ424g6IKL4lQAr
	bcfqc6smxYe+zmhZeSWws7lt0nCvPuG6bbubuD3n1+46ZuYIo8nfpNZDK/b1o/ii0Rk=
X-Gm-Gg: AZFdTZcOBnvbM4Ey6y2q3JSRyshTigOacq1mX5hNA1p8c/BXGzWBMiCYWALaq3RG16z
	QQDzK4BhLYpbaCMIiErzowcz+3cX1Uf5ORtSJfIH8ErsW+z7b0PKRReNo2ZyNnkBvJzqRB1AGYo
	ztN0ZMFgq7sxPg3QEdX8C7yfg2YfmyCstMfwXbOQrHGj5G0Wp2za0a62SIB5fISwZ6RdimKj6+j
	VOzy2F7MSHO6RCkYg82Ec90UNGbim2FSDeH+9uqogIN1mzE6QbZr8RDk8Qrr1jKbeTdoW4yKu49
	uSE/gwc8Qx/sJzVJD7GGac0iYU/B8PIFYbJGTxWPbQfTbmCD9uMZU8KVeTSaV+hOcMadlgab9Tw
	M/VVG7CcPuQ6JwrEUI2sUShjpzL1djDiwI+DDE0UgvESqpXF0ePkw3JX4CfQFHrPYLAdef0o72Z
	T5WOgS1r4JTsZ9fdqAOqTcJZ0bAd7jAH6BS7NK1S/y3F3Ug1q6POJcFesztUJd8pzBB/kStmveL
	6/ksv213xXEUXfG3eHkphSVslaz0Hss/SxwdHhUPVnX+FagQ0Vv83tVKuUSQg6t1dy/ugLLXTC7
	07MNJr4ShJSRah2YuvlXnmNvbMDmmwXSZ+6IynP4zgNf0avD3aC4Qb17GN5zZU/3eZiOI8FY1m6
	C1/0uT5loMcE=
X-Received: by 2002:a17:90b:590f:b0:3b9:5ccb:6b50 with SMTP id 98e67ed59e1d1-3b9702a1dc6mr2102213a91.58.1797533028395;
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:43:48 -0800 (PST)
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
Subject: [PATCH net v2 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:24 -0700
Message-ID: <20261217184316.28888-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_104349_373798_49ABEABB 
X-CRM114-Status: GOOD (  10.33  )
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
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc6..d25e6d7cd1ee 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3


