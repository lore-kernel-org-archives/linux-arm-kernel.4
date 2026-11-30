Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DD4606A331
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ogI8W+Rh;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=hq0i7rko
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IP7mP8ntLhLhMo80XDqkr/knH2FpU8D0LKuEcHX0VSk=; b=ogI8W+RhAA2ElR
	PFIiR4N/lEBcHr7a1VFGcDbyDQi3y9GNxyo7Nx2lJ5Gi2YK+dnZOpzbPpRh5lO/oF08oVbFkLRKri
	Zce0JzGVQ7WgpObwReUYeCsCNHg8eVjo/8z47degYIhCWjNMiXijwTddHemoMbGuZgPwvYwiO4KvJ
	a0CyePGRb718Qf1l/p1XBdR7ZDyhNLVvMMrXGI6QkRAxNgDeJC0M7Vyc/Koddd3Cflt1iJhKLLzZK
	yu5ce3GcOyWd9aGcue1RZ3uUPT55ZXccF29M4DRfF7tNoJHpALuYNRHkTPTw+FP6qvV+/tWMIgHG1
	kdDO3S2yO7/Sv9I3arJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsGK-0000000391C-2qrq;
	Mon, 30 Nov 2026 03:41:08 +0000
Received: from cmccmta8.chinamobile.com ([111.22.67.151])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsGG-000000038zs-0W0w
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:41:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=hq0i7rkoPGqxY/UEQuek6sWeXnIcpru7GrlkY/MPT7uFAMsG6Gr+n3U24Gomygu+O106qjbYAe1IX
	 Xf7h8O6SV6ia02OI+rXVV7rWeSxu2hYQsEAcYd7iUA2buT8g1NxtLl/XO6UUzRm7p1VS0Tc8GXBK2t
	 p3G/kn8jl+9yoYyg=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0cf04853c-b30a6;
	Mon, 30 Nov 2026 11:40:57 +0800 (CST)
X-RM-TRANSID: 2ee26b0cf04853c-b30a6
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr04-12004 (RichMail) with SMTP id 2ee46b0cf04661f-e4af9;
	Mon, 30 Nov 2026 11:40:57 +0800 (CST)
X-RM-TRANSID: 2ee46b0cf04661f-e4af9
From: zhaofeng2 <zhaofeng2@cmss.chinamobile.com>
To: Sudeep Holla <sudeep.holla@arm.com>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: arm-cci: fix OF node leak in __cci_ace_get_port()
Date: Mon, 30 Nov 2026 11:40:54 +0800
Message-ID: <20261130034055.1344-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261127074222.466-1-zhaofeng2@cmss.chinamobile.com>
References: <20261127074222.466-1-zhaofeng2@cmss.chinamobile.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_194105_472436_7285FACC 
X-CRM114-Status: UNSURE (   5.67  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>

Hi Sudeep,

Please drop this patch.  The leak was already fixed upstream by
commit 810ccc792193 ("bus: arm-cci: Drop cci-control-port node
reference in __cci_ace_get_port()"); my patch was written against
an older tree and duplicates that fix.

Sorry for the noise.

Thanks,
Zhao Feng



