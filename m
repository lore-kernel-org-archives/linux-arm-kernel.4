Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B501606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 21:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rZm3CbHF;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Fe/aixXo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=; b=rZm3CbHFnhYfHK
	L/uQ8sp7vLrNS7CjFXqKEf8JNoBYJLfS3vd2Ao/6j9lDL/Hr3hc+U4F/QeURFsI2h1teehQStg4iu
	bZAqhUY4R+Jy3UJ0Tg+krnenudiEiIlWGjRqXB90C9rkv/hTi+Swvmr2PUbPWkftbVSfchSrma+BO
	pJf3ZteQy6cEeO5Rhq2J5SXJQKndpTxrIDYvbF9QiZeBsbfpZ4z3C8o1iuNH86fRgM7kLoVJA/7St
	q2TRCp9v1Xss0VEvA3ZSVOcKZ1YVX6049OLzDF5nMIXcjtvOPVYI8YwGxUikR6nscDc1bmNTZ0IBB
	//cR9/8l70QYcIGmyoeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeean-00000003cV8-3rWs;
	Fri, 18 Dec 2026 20:30:17 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeeac-00000003cPI-1Ps2
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 20:30:11 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f020d0169eso13298755ad.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 12:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=t0.technology; s=google; t=1797625805; x=1798230605; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=Fe/aixXoFQVERQD5XVzlnQ3M5In/kTBqrxSKcmvts56UDWGumHYfdnFeV6tMRgwVbp
         A0OvYgrUisl3djsDHKPNZc0mJkYZT7nM5rpUFcdLo2nRe9PxcCTIwWgJxrdSQtvWkwuw
         c0qXByFs7g55AqPsB9cEZ2+UYJQkXHiQya120zCUYFt8LEYkEQgtV54zRfnJqK7pFZnj
         gC9xjck8NuoEZLaJ/l/g7i13CuVLd5afYZ/A332DxXs0A6jX4imyvbM0v7KixP/rZHva
         r/bxiLqg636MJDTMMDUlL8whXHXoVhMICSo/7TJIU7fRC6uF3487v8XexM+QuHhK8442
         zv6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797625805; x=1798230605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=949AGbJDuxR7zUv3Szr3D9QdaWl/kH0Pw6GDH5jxng4=;
        b=hvCpQPGKVP36pyixwv5/UA5yZuATvTF0CVO+cdU0uR686kMGiAjHvQuyjm5KpSLJwx
         4WCKaZWSbcU/rFdC5sW1Kj1o9ucua8VYXoOHPqUAfFV1wiowqFBMuXCrWsWLWRKa+ML2
         ikJKdJHjHcFioLAJ0p8rKu2lEYXUZDDgzbl6KZZ0lf0reIDLNFP6+2E2PeUh28Ua+NME
         aiZjS3JZZiUzuQlyh3vxpU62lzKuroibBaKzP09H/LNj1yFdGDqHWFZBCXNKuxiBUv3G
         oCAK7mz2YNQ9kpgKh5Mq6N18VYrmIY5y/c3s4MX2rLEuV72MHtQUP0HrUp9r0BxMosep
         iYJA==
X-Forwarded-Encrypted: i=1; AL+hErHjceh2hkD11J2uKYo7IMi8GE4dEDzAuVvnN69rJ3fdIA6ZMoA1j7U1NMPVscEPjoUHqy08kYWxBRVZl7pbnFkX@lists.infradead.org
X-Gm-Message-State: AB4q+uH/J28WJA6Yxo01iiy6hvWjyZIsf/qqNPIzrZp+5186ZunDbXFq
	fliChH/PcpO8IHJfQ4O4HYDBClJOV8DYpOMUWLm4WuJ1wO7JMJs3TQjALg4gYmzr54s=
X-Gm-Gg: AZFdTZdBpE+Laymb59JrPboLJ4pN1CuLl3yIL90wTTtE59475/DBHSDzzC6YTL7W0WK
	GudQ1LpcCsGJVzIUYgBizzNQ66+MEgQDVov4f+qbh7abt1oyZP98vQwq2IzzzX3DjcTzFmMTibE
	q2pyovKk5apXX0arRTWbjXbkSba74de97ZZFlAYnNVLbGehfbc4fCsci9XWS28PblwRy3nxlxN9
	EGam6mtY3+nOG6pmb3iVMKVcj+gcdXDZneeZqYbGx8M19FrjZB8s3lcBouFcVFkMyMzcjvLV54v
	p2bRg6eK6PfBFmGDfVCEa/4rjldA6cww8iyAPTJAq4WmusPzOSky1LQcn4xU97F64nPo39T1zP3
	zyaMVkSmlcdU038j4AKzzHVmsNDdDxo9Re/P+fcAf9d172ZRwrTaKD4TJAoM2MZIxwsmq0TIMar
	bof2Z9ZLKU9czSP3UkebmkZxGxaaYrbZf/NoYcy4u/U3d9dtOJFHNpGHZCR2Yh6OeS1S8cx05oR
	4e8iNl3sn9JKlMBwVYSZuDrSmAq7FJnNCPJa+ulmFHIUofjynE8LcbUWAEbBuXVlBWdo9vYac4d
	x/nKezHHA9yPjAcHttOJgP3zZmfBELYU+C0RDq3TnSCy4NIxi8GumJ5RJf6YupzoNwS8GO5U6SJ
	3aSGz3VPJAu0r9Q==
X-Received: by 2002:a17:903:2ac4:b0:2ef:d157:e128 with SMTP id d9443c01a7336-2f549264a35mr61477685ad.52.1797625805408;
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 12:30:05 -0800 (PST)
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
Subject: [PATCH net v3 4/9] ixgbe: free the frame copy when XSK zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:58 -0700
Message-ID: <20261218202953.3275-15-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_123010_031829_8C94CAA1 
X-CRM114-Status: GOOD (  11.92  )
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
index 0d56466956c1f..37ca74862331d 100644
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


