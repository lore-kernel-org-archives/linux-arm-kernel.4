Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680DE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 14:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M3RK8s7y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxA5PNF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=; b=M3RK8s7ybnUDed
	5Qs4k0veCKmKNxGtf6QbWXCkh7Uz+qKeWAFGi2eg0wVg3yhK0RKKmZaUDMLYoCZxSRxKSHSjYwx9u
	D9v5ZwwrpyeGsV9a/1EjtmIxmjwiCi8/8H2Ebyz2/i0xYGCXNAaCrbAkmD+/XvibjzT/eXNaqsXi+
	a13fudj6YKtFIdRizzMj+vJBmiI9ZINp9ihhBHcOldIBHuNcdslX0dcN+2BZoErZIkQI8iCxyBYtz
	sXBIdeBvch4kyzoGS/HhSygWW4eWIa7lLcretD1L8zNp7+V/+G6k/CdVocZdb/jH5OUCQhGCmHVf4
	z14YhejOVqJM5Ndj5OZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZYO-00000005xGP-12EF;
	Mon, 07 Dec 2026 14:18:56 +0000
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZYM-00000005xFM-2JWi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 14:18:55 +0000
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-ce1525052a1so378059a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 06:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653134; x=1797257934; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=AxA5PNF1lHhq+jEdltHreqFgfkD+qy+KkItxYBnd8ttox8HLKb3teH3w1+Is1oYR3W
         oNw8Sp3EEVGHnjQgGXzPhewmfg0DoPDgQVVIVuTpQ4JZFAZ8SuQhyCVSMnq3smrHEhOE
         /FW5ZCc9rG07B/whSBcll4lkV20HXijrBx2dUva8eo8Twqn7LZWPSUXyZVZwPjuJrCtH
         YKVFTMlnRLWSblTZMcyT7gLhplc3314EKz8Mzf+gun6vub3U/7l6lwmimgD17QYOykLt
         cMNoY4b3qvYgTxSweJdbYCFbpu6A8ZhTYsxNNMkVkOCQWfOjDc07z72YYmkIZ/uOeo+A
         /c1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653134; x=1797257934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=MjvI7RK6uAuO6UWn6UfE0+1CbPNjpc+NKewuwvdwLvRZOIQTeY6BkAXFEeJcpoDvui
         RVNkeogtBUtlyRhdlpcN8CKpPSxSQqxw+GBahBEFxJCoheapsf4tmOblkWNu4mvTi5q7
         /sWo96jca443maQDQgcxrja45P/YcfiAwc00/iGs3VPbCbeIhrvVR4q0MUZACA0PVJ8i
         N1ag6h4WeIhgZDT5Vfwc8Xv+vqWA2zl9WWNce+Dfcvo7IPH8Ob1SeC72occb3wHE6rcC
         qEolAyRTHVXc8gpc7Uhl92ORwAuZIV5bSRodBaw0BBg6RSuCd2UoFUaSOEpmxUO+BQ2t
         Qw7A==
X-Forwarded-Encrypted: i=1; AL+hErGGnLcXkWvu7DrrJXjpa5AgveDnVqyURl0ssQHZjL43020DEVQR+JCzTq/RALnBgQbGFSrpV1PcNWQ/U5WCeGJ9@lists.infradead.org
X-Gm-Message-State: APuU4Z/iOOyRpr6rTJdkDnWWHmOlaPymrrNTSxLceuEBgCAEHCOjrGph
	l+gV9X93bfduWNf9P/FMmXW8CMg9W4iIFH0vteiqnYMIflh4CzYPr7lE
X-Gm-Gg: AZFdTZfZ0PX7jvTwSIjMrFEmcozE59ofyPw8zTg5IlEpd5lFJte+VitsrlPOf1R6sBc
	uCyIshR7PQ/zAcPsYl9gF3uKwUIg6AvyPm++UTWPnIjAnKTLpF0Zu7/WYAFXJrU7oWTAB2q4ZJM
	tyZzEVbaQHEmbABFiOcuQHdkFBskfJtw/ZGg/oa/Eqst6Bayx/YhVbQBIacHxnjqhUny6v6z15K
	IUphGHX5LU+cXAvWdf4Ux7SykVZ79KPUj5b6YMFBYtb/BC2dXBHhPnYWLLvtg56DKStSrJ27+2N
	kuPG4JDYuJiXmIb8p6vD1wSuP0vQj5f+f8C8RP/4CV3+mV8LXPX5HWrL9LV73QhZfZpPGgVa2HZ
	7RbKaGXn7bNQDraANowAqMGoQdVtPY6FWsdOrc5wCRqkFr4Nzo2FkOcLqThaZG1df6y22vOpaE2
	Ofoqw7hd3PWZvAp9aj0IzoS4FVGKMfHb3mfB9Fw6c5t86xtNe/up0O1e+AKcXKsCI7mdl3CIh2l
	oF82iR4/tZdT7v0ML5q4GeKw4wFISyeEOZtmoVLAc126ALhtT1Q3K7HLqco+EoahVm0omyrfhAs
	ejazhq2ilJFb
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr10394244637.25.1796653133557;
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5085334a12.26.2026.12.07.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: lorenzo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Tue,  8 Dec 2026 00:18:43 +1000
Message-ID: <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-4-gilroyscott1970@gmail.com> <axazK1i6rGKqvSIs@lore-desk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_061854_592127_00D27E30 
X-CRM114-Status: GOOD (  14.22  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lorenzo,

Thanks for the review.

> why do you need to use __airoha_npu_send_msg() here? I do not think you are
> waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
> missiing something?

airoha_npu_ppe_stats_setup() does use the reply: right after the send it
does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
address is filled in by the NPU in its response. With
airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
would stay 0 and we would ioremap address 0. It is the only SET caller
that reads the response, so I kept it on __airoha_npu_send_msg() and
left airoha_npu_send_msg() without a copy-back for all the others.

> can you just move it in the for loop above? Maybe you need to move even
> dma_set_mask_and_coherent() but I guess that's fine.

Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
cores loop and the mailbox buffer is allocated there. The DMA pool is
already attached at that point (airoha_npu_reserve_mem_region() runs
before it), so the buffers still come from the pool.

I will wait for the other reviews before sending v2.

Regards,
Chris

