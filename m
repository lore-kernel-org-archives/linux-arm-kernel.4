Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C69606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PsgAySSH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3DarlGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=; b=PsgAySSHDxzxHp
	Qz2/l5y/VnaLO6UA3AeH9RaNX4HmlHOmwrKIGYvTdQK563ACPOD/S7e18p6iPvKRhNXnD2hrp89uK
	PXdzdKqPJhm6uMssPSz8nVfgjzV1/OT2Bttv9xPaIWRMxhjQMBAEWScuIu2Gw3M4H9zH4ZwDwNTXn
	mLK/M1lsqdeNAs5/eOlL6YQ4h44qLENoSjSzrJhqrBuY8dBERXF5cy3uSi4/eTc1Eic+M8Ixf5/79
	DxHJWdHZAnKiGpu/9rxKWgZTyx6qoffl0Zg2s/1h2ln4tr/6x39cLONlJHtOY3AJ+krAPzw0Vr5kT
	YhQrQmRzwtt5UXIdvO+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG3w-0000000BtX2-1Y6C;
	Wed, 09 Dec 2026 11:42:20 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG3u-0000000BtWC-0xqO
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:42:19 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8e0efd1bd5aso472068b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816537; x=1797421337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=;
        b=A3DarlGOw6gnARI9BY0Xjay79LvKfNwgJArYZlaIE4Z76l1OK9v4yZKwHXoxb3TLkH
         2bf5XGlknvsufQwNbwoUGNniKZ4uBe97swc5LyISmRxtpz/IHol+YShxuF5xxVhlRARh
         4N+ttMF28WXKL4f5yGR4ciYGx1ES+1/PC0HcKMLaIC/odE4KlcGCYHJHEe0n0n8rt4kq
         fZ9cP43hxfDHaxxleHCtAUiL1yCfpS1guD7tXVxNvZLljRfGo7vkLljb9q3nQDeTMuu2
         7XuXyx7gu1SGdwanAxMAFIKX2xiz0pjrRJogybV9ns7mfq/mMMV3/N2uxJrBEdayWxMv
         A34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816537; x=1797421337;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0ZwKR8lYZY5c1bd0/jNUqe5ETBVpYzMuECH9HvMwx8=;
        b=dxcrvtD40ZNB7ZAQdpnG6qZXBFjyGsXcvQXHLRt6bZw3Wj9iS7ef5kblSNhlAfu+Ge
         VOD4h2ESePohHs8LNTtfzv9ijrZ/g+p1ZL1rgJhwQryVoVKIwarz6d/X4/i0deyvf19q
         fDyGTpuj+I48iCWzJGwK0aMcsGTH0Qt8dXnMZQx0z/8Eax3uYbRTn5GXBu9QcmFfV2IS
         +ybh/gFL7JVbDhXMpgYaaFeHy0Ku4ZcQ2Q+UtEjl2K3d98JNPxUQxbXW57QhGKWdJrLv
         t2uwTYfec+s3bFGHheHrxuPPLq4Uo4fjlSoNUqzwYqChQZ22t1l4CGPMxSeADULfenfC
         E/WA==
X-Forwarded-Encrypted: i=1; AL+hErF+s+vL4rUxbO6Rr+kkcahl61GFjdbVncEqKeWwY32Hcp8tLD9V9XFg/qWY3mrpREh6+rOWglLjV1G8ljdq68Jd@lists.infradead.org
X-Gm-Message-State: AB4q+uHtiFqACYa9KjUla28y7ilE9qnQ8uvQOp9R8lpBB6dC4Zp/F5XX
	lMEEY0cjgsIpd2vdjxQQEBhsnzsGkA9NfSyVZWfYfhAqjSTXqTiLl2njz6d3Gw==
X-Gm-Gg: AZFdTZd8+4Z8DBed2LdezPq0tREsRYGCEOwNd1HQbebswwaQD+MH9fy6JzCv9Th9L/A
	SmAlOzKGjNpF0T1jzAkDewqNhVS4NUpRY5CsEu4JcVZkm/N+RwrZz0ZS7e3etoUxhk2qap8P2/J
	ViLU0X0GszQVleuA8ivzL2bqYpBqqz0IQtHwmlk9uwhyre73ZvhKli4RQ2vdGS//pynj2QRfsa8
	Xte70TxM2AfroYFlrIArTc/9pxKF7edcvYF7MOXIXYP5wwzfpOn7sAmkWr1dYRWikYmj11FTAun
	dgS8h0N+U27EOuStVKitG5DN6AgcUH9kB7afDUKz2qHDkHpRhTzvkBUT/cvk+tIVRkpKjmDA646
	JENGI7rW6VYijjq01rg9Hck3szk0aDzE5iX2hMn6vsTotzN/mQSOb+J/GUyhK1rNtK1lmGAn3Sq
	GUqaOxZ3JXAT2Dyk0ZTBw5dX8Lgh8COF04QyR+YytSlQC45hOAIHyiAub1243hirwl4SLHsnKGG
	THkHadWItr6S5z8DsulM7w2tmhzTOsmySBmKGse/DeAm2JiZFiYDOmmFbcjqEbECvW/3jLyIPEB
	ERsXusNHw87QEqi2Qz9LdF7fsOgwAqWm8Q==
X-Received: by 2002:a17:90b:3809:b0:3ac:a11a:7c7f with SMTP id 98e67ed59e1d1-3b86f6b969amr2483726a91.23.1796816536981;
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8846513e0sm1854484a91.13.2026.12.09.03.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:16 -0800 (PST)
From: Ping Li <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	James Morse <james.morse@arm.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
Date: Wed,  9 Dec 2026 19:42:11 +0800
Message-Id: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <977141e0-02cb-4be6-a413-aff13e9995cd@arm.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034218_268294_7307E03B 
X-CRM114-Status: UNSURE (   8.15  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben, Hi Reinette,

Thanks for sorting this out. Reinette, thanks for the detailed look -
and good point on IS_ERR_OR_NULL().

I'm happy to prepare a v2: switch the guard's cleanup condition to
!IS_ERR_OR_NULL(), drop the Fixes tag, and update the commit message
back to the internal-consistency description (without the resctrl
justification). Would you like a v2 from me, or would you rather pick
it up again from your side with these changes? Either works for me.

Thanks,
Ping

