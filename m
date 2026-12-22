Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6EB606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FO8kAh18;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Hre3Ok+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qYQqKP4CErOz46k+vbohX1w2uQjC8HqA4scoc1UrRB0=; b=FO8kAh18yUPZSL
	5Id7gNsp167wr3AfzAkvJAe4SPSVJYioCtLwnoSvrKGaIGPpETNSVk8XmB16+ciWDnlrn+Nf3he+C
	Cyx+eDtGaG2XMhdkh3tt4MSGi4rtoaY6Ue7IULOuMJr61kWgp7Dm5c6k6yufjqRV5AhyI/GLY/lbW
	HIHV4JObFXjyZBhcjmsxuUIZ4w25K5foMGVFJFcwfA5qdD2GPreFpP7XrXn9wtDo6oB7aoYiQAJxH
	f28/0vHXt/oRnzk7LYGrNytfZ9CGoyNvqBxBBrqkinAIfWKv6qArkHitQLipbA9BRltFmBPVO9ZMx
	ax53bPn25RAI84gXO+Pg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfywD-0000000Ac7V-44Ai;
	Tue, 22 Dec 2026 12:25:53 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyw9-0000000Ac3B-3qy4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:25:52 +0000
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71d932291;
	Tue, 22 Dec 2026 20:25:43 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: jbrunet@baylibre.com
Cc: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] clk: nuvoton: Manage MA35D1 mux clocks with the controller
Date: Tue, 22 Dec 2026 20:25:42 +0800
Message-ID: <20261222122542.1097272-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179578998230.3130490.7646408699296668212.b4-review@b4>
References: <20261126-a35bb25eb5-u10-0@mail.sdu.edu.cn> <179578998230.3130490.7646408699296668212.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa29db6f80a03a1kunmb8e3ecc31410ed
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0lLVklLQh4eHh9LHUJMT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Hre3Ok+xZNoRZMANH69ozR67+PynP/tfnf7f/ZSBYET8cEW8LQ7ZR0stttyUg6DSDkj4iVP2mfF+UFf0gEJhoJZVuo55D9J+qVJ412O2zwys9UcYbgf3DfafY3y4FaGwpH/heSG+l/evhwB5/ZI4Gvl+f0z+Qsd2WHPnBgxwjHg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=qYQqKP4CErOz46k+vbohX1w2uQjC8HqA4scoc1UrRB0=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_042550_185913_3A776EE8 
X-CRM114-Status: UNSURE (   5.89  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

On Fri, Nov 27, 2026 at 03:33:02PM +0100, Jerome Brunet wrote:
> This does not apply on top Miquel's work, see clk-nuvoton branch.
> If the problem is still present, please rebase re-submit.

Thanks for the pointer.

I checked current mainline now that Miquel's clk-nuvoton changes have
landed: ma35d1_clk_mux_parent() and ma35d1_clk_mux() (as well as
ma35d1_clk_fixed() right above them) still use unmanaged registration.
I have rebased onto mainline and sent a v2 covering both the fixed-rate
and mux helpers.

Best regards,
Guangshuo

