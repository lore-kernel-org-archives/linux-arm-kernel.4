Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5503B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 04:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tvh9Zrqg;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=WYyN944h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=toAVnV+jIbdBEa3HMBB6gEV3+lfqg4sO858oGE/Ouig=; b=tvh9Zrqgj02wspd8lhu7Uofv6f
	4LHNsY8ySvMOpqmFQZ2+Pg2cj206ITrvWEhTBitdOaZEYeoFhelE4S/XU/Ucmdl64xfvQJpyeFboW
	wIKk9bm/SLL3YCKedFSkwuifCLE0qdp9sCkS+6tShpR0cevXKmUVrkOW7+8Rx/wkrHl1lj3U/CtGs
	RJOTIKGIYvgYiD5e93yO1IDiOS0xj9NHinfMLfdl9+kNgxAnz7oyb0gx0govbJ8Ej0uFkpY2i4gMt
	sBk5DsqDemSeCjkr+Un+v04R8ZTvgpFgr+BMK+4HjrBJC2Rs1Lf4JG+PcTGS+8NTWXoRxtlJzcBJj
	xtyfBDmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZb-00000001Aje-0WOZ;
	Fri, 18 Dec 2026 04:28:03 +0000
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xePZX-00000001AiV-0qEB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 04:28:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797568069; bh=toAVnV+jIbdBEa3HMBB6gEV3+lfqg4sO858oGE/Ouig=;
	h=From:To:Cc:Subject:Date;
	b=WYyN944hMdsb9UPRTwhgpKiNa+86bG1p+OQxLKLuGlaqRxbTPgz3OdyEVVUvBHVYT
	 Wkacik3J1duflkTUZxFaBx95hdyVvPAccj56W11tG4JTy126GbzyGEJ4yPaeqrrj2S
	 W7lQUhU1T9+4oiF+zCyPWfFbvi4pMjnq5M5jxa5s=
Received: from LAPTOP-A8STVENV ([39.170.111.4])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 6EA25646; Fri, 18 Dec 2026 12:27:42 +0800
X-QQ-mid: xmsmtpt1797568062tcgi2kzie
Message-ID: <tencent_DCB322CABD5DD8510B1400EA9CB7A6927B08@qq.com>
X-QQ-XMAILINFO: ODafEzNm5Exj+B3QabqQsdR+siIbwOxp/8wASKb7BqdfqoTjZZyBxbfcaeyh+z
	 r+bZpVt/Xe1bWEEzpHkcqagasA+Ysnd5J3EKI1SVsM/gMcBkf4+21SlxeZJTBNRMuppgW7B2/5iC
	 ueb1xbp6AR1MZJg5Rd+3drYmDbaXjArUZ6SC5lenK3D++xc7rbCpOANIePs4ZlBFbRvMHBW3yfj0
	 XLsT0FavohGFj4xzt5C5q3ynW1Ss6UvoZGxs1vEbLqxb/wimbxp9OD7YAmlbDWS9MBdvfuch2ZIf
	 QY6TdJs9bh7UTnmhMBJThPf6x6JQ3YoJaMpq77v6kPQ6hAp0WqTGgDZyDTKcXFyUXjNYXlmLnGH+
	 T82vbFPYcUD/kyayiOtyo/wk8yLRjL7elTRsbYFFElkYvSXWSYjAPlMcabDYe1PqikRqd5mUtNxp
	 iSv9W0oHm6/yKVCJ0tIu5iENnYmI62UnbKRM8x3MwL2ysKyxkh3lbcNFriMTJEbIDYeM5foxPD0/
	 RCk5ktZrt7kqn+vod0v2NcqGb2pw5oAKlxwaSh8UXvk4Od0CXmDLQLad1TVkR7Div6Bu7xmf7RvX
	 o7hZYWmAKD6IBaoX6fKTcJdSROnukp6jNaHCa7nX5THPVzAGK8aYKfeGm9aAITI0PWXd5WuaWAI8
	 P6kgWo7F3X8E8+MewH7BB5a+RDi8kzJzdoQcLP6Qk1G67I7trFLkOwhE7LUWp2A6igBztW4AvNPl
	 nFmy+lwjc15r2NW4NfSETtnCim4ahW5p55f5xkRaAhQOfFx5Dv5zVdL6zcHNDg+3UqCa1DXlkfI5
	 8J5prz0jKxHkKoTLOifuiOLm2m+W+3okNQnd1M77MEhJyD6xjcclm7GXVYbYiXgY8GnfuhX1J0SJ
	 JHLJJMdd/YlQlwLvxbnZZ9wI/aix5dQilqj8hV/N9+ySY0pldW2zzG5th6GHMuq/i+v9XdQru4E9
	 SpYKqLorWP68WnwDtej58AxMh4cUTEZs8PxHGvB5VFQvhPdOUfsm8uXm2A+UyEcsN0UelQck1Mzz
	 12Rggg5f5TbBNgdVLXdJizBKm4NZatS+XynI/MPUN/f2dR/k6o
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: horms@kernel.org,
	MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 0/2] net: ti: icssg-prueth: fix node and fixed PHY
 leaks
Date: Fri, 18 Dec 2026 12:27:38 +0800
X-OQ-MSGID: <20261218042740.1099-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_202759_994802_D8522AD8 
X-CRM114-Status: UNSURE (   3.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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

Split the device node reference fix and the fixed PHY unregister,=0D
as requested.=0D
=0D
v1: https://lore.kernel.org/netdev/20261128165947.320-1-2522445001@qq.com/=
=0D
=0D
---=0D
Yuwei Chen=0D


