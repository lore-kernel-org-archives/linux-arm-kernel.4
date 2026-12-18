Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F63606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=guDCIOur;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=JN2le6NU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=; b=guDCIOur/J6Q3n
	6raeLWoRCrJPCSR32l6FdLmbYoIHEvLs9QvA86qU5VswGomfO0mnRaEj4NfUgUUMZX/Y55RKTYgLm
	u+ctMnLh/+eaTuSt77NvfRpyRdswlOV4fAkwOgalo6+bOpJsLSM7MjQO6bPyj5PMt7yAGsOX9ud5c
	odw8tmBl/xSEJyMCpONOmkpu5xeQRsZvAJNdBLr4MMsMrRTquhMMQEpBiwnptTstakMcXWQvVzK1k
	8eXN/l9cowUs1TFrS8OggQCqPqdPid+Css1AJid7wmQZE40i9n+VIQ+xJdYwnYZAqaW8elIJHjhwe
	Vw2Pe8CC6uCle9AHXSgA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeao-00000003cVJ-0BLs;
	Fri, 18 Dec 2026 20:30:18 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeaf-00000003cQ5-2bDf
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:12 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f52b18e6d0so11858065ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625809; x=1798230609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=JN2le6NUu39AIj8pttZBWo70PSvmbaNy9pC+4tokdgXhH35j8G6/KAiyYk0BqeDccq
         o/6/02jyKGLsJ1U+94YtH/RGZ4QXiZsJRNYzfbYqA9fUYff3q83TExVc8AuXIsRg8faE
         HOwOJ/Z/QREriBNbfphcFK/0j6i0MW3wVDh5VSgETSkN90z4e+jOSFuuiVYshA6O7Fvg
         DsdEInMOmnwovtGCuL3W7wKo2btgyafaAoWJ5hOPVouU1J6h7C3wpPVVSZ/7KxfuFB/g
         uw7Ogp1Ahklv1lEQsGSu0iBsWjY+daXAHE7ChObcAL0hdIXZMSy7D8XwMttUbFea1pci
         qaiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625809; x=1798230609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
        b=IGUgqjRpbJA/ozl9CzYE4eJQvu6fMLc9J1ZNvBGXyzPbIZDZ/WQ399/2ceI/FoJnt/
         NJkUs3h1ABSqkHtLtHH7LjFzZ8nHkenUOVXzA2ncKuO1S1SceVI+bqpNVNRCESXCTeId
         HUul8UuVtiwwt2SuFKLJd90dWccnXWXzlkzSumLTpwe90ysh0wSG2ETurkphecooQgME
         bwpEMIj9DnctOcFZjM5/EjMv8C67DnNo6p8LlmOiSse1d3qWS8OPA9CsnPWmZpKWONWN
         ilhZRKgEEtSHSzjQs91Bre+hTTQMUDPO/4zEvEhhZ37WsirYxsdOCx8N1Ti/oCQgo3C5
         Kp9g==
X-Forwarded-Encrypted: i=1; AL+hErFcgPMPHcANcu7t8VAmk7S9+mfH+s3QEQnxs+2HTRknDBLWI1ARE81K679ZfNEnVgj4rI+ahy0L0cUGKYQ4w6/x@lists.infradead.org
X-Gm-Message-State: AB4q+uEsu4rsaaLyRsblUq9Jketl1FhiBP4hMh3jTX7f7Aez/jzQHipG
	5qw568Y3Kj52ZC7dvzX3FX9OkDGcmZWO3Y+Gt8j+EPpRhARz89E9nZlUCG34//XUz4A=
X-Gm-Gg: AZFdTZfzX4CfJKrR1XaOpp57NEvH+PT0dQ497fyWsQ5cSMajdRycMWcVOXftTNaVXSR
	jSa88yeYdEI0UIE3FlUWOIsZvVYivgzMF2UWnpXUfX8pK6LqriF8cExG1WLHoMKJWIKSR+WNcQp
	Pptkz92aMowWQIlCVahPNnAzgdxBGD4WHW5rDXcpmjrwZGrHX8kD7FYMbEMWzpVR0MCcFT2rP3m
	hqrG+tXxrvRdF7EQsP16am+vxAqR+ZxavyEa6oxlCrE+dW0LHTuihRMdIvu5Q7gKdMxYO1fOBxJ
	WuykZ3ZYHG5UwFOVpc6ev67yL7YyM7r9IaUKL+99kF8Ij2SIufxwKaakuE8c8Vt0Q6vWyNYvDwL
	Cpyne1NGg3nh2vnD6k4X+uORQPFh7WUDHQK7zyRK+Ivo05vSaRDMhGZvJFBcl/NsFAunx2UNqEq
	ItwVptw3MGCBW6+128Z9UakETfXCJnlmVCrXeqL4XfIMOwnzwSZeqH/6uTn7+T41+aIa84oSymQ
	7TsVG6e4x4TakdBqLbRIsWnMx6dUbwPgEpakIGTZhxPxl7KV164kdqsfryjNHmPucAHCaDr7S10
	Eet7weMvIZ8MD8GvZCb/QeCfgC8LGrunBSH2nvVInSPbAdDs9nNs4P2sd5h40EwpUDx/gsbhTrZ
	fLRqoxKkIrnkJtw==
X-Received: by 2002:a17:903:1a83:b0:2f4:992b:dbcf with SMTP id d9443c01a7336-2f5492754c8mr57402905ad.52.1797625808991;
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:08 -0800 (PST)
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
Subject: [PATCH net v3 7/9] tsnep: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:01 -0700
Message-ID: <20261218202953.3275-18-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123010_119651_86692CAB 
X-CRM114-Status: GOOD (  10.44  )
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
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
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


