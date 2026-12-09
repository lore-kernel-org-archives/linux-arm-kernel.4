Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC4A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TiBJ/YEu;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=KcEBWI3I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oqVhZ1hGs/z0YJ4Jn4x6BSxV0oeBaTLsAtslau5N3ZU=; b=TiBJ/YEug3ckwy
	0PKuJui+uRJvuI/8T4omwj4mKs6JiN7oUeoQo3r0KwcpsgejhTAVllk23YrS7xMgVxs07f9GA5wJG
	NO87Wq4mvaAA+yel7PlfJNG3QC5g2Vb78IuV9S5TOfniOlQg/6q7mj3lsPSqEIW3PFgu0CD7mIabp
	E8086xt5K59a6qFufp31cXofUWHgZ6ZtyXdWmfgEK0hf+52SCBvacpxKihQ+8R+ouwgUkgLwW8Ote
	iLtbsezcoXpdgcs1l2hsVPI4cH6CFPb+bck2e70UKgKjY/XCj5j3tLsNjFfIpIL+KaNBv/OAGquNx
	BmFFXMRS0bmu91StuBMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEzl-0000000BaEY-34Ex;
	Wed, 09 Dec 2026 10:33:57 +0000
Received: from cmccmta4.chinamobile.com ([111.22.67.137])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEze-0000000BaBE-0kcX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:33:56 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=KcEBWI3Ico+YpQXoI6ckEfYugaX09j9Sxgejzpz9JOkACLEb5jDTCsmM7W6fhR0XAEExizLTkBG2L
	 l90uWnYmbGFXe6qctaXdNO8OeKZ4DfyImR36yTEUIf5VS+atfyqxS8OPHYqOWfLib/wmtJKVggKSLg
	 aykvRi2GBhUdJwbY=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b192e83b16-71f13;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID: 2ee86b192e83b16-71f13
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from Z04181456177947 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b192e81096-56c90;
	Wed, 09 Dec 2026 18:33:39 +0800 (CST)
X-RM-TRANSID: 2ee36b192e81096-56c90
From: Zhao Feng <zhaofeng2@cmss.chinamobile.com>
To: Christophe Leroy <chleroy@kernel.org>
Cc: Zhao Feng <zhaofeng2@cmss.chinamobile.com>,
	Li Yang <leoyang.li@nxp.com>,
	Roy Pledge <Roy.Pledge@nxp.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] soc: fsl: qbman: fix OF node leak in qbman_init_private_mem()
Date: Wed,  9 Dec 2026 18:33:35 +0800
Message-ID: <20261209103336.95-1-zhaofeng2@cmss.chinamobile.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
References: <51da26a4-4a12-4e59-946d-3f54a9ded957@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_023352_388027_AEAC03E6 
X-CRM114-Status: UNSURE (   6.72  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:59:38AM +0100, Christophe Leroy (CS GROUP) wrote:
> I have the feeling this is already fixed by
> https://git.kernel.org/pub/scm/linux/kernel/git/chleroy/linux.git/commit/?h=soc_fsl&id=a8404977c6f938435e88f6d3e17a21c1b4c05413
>
> Please confirm.

Confirmed.

Commit a8404977c6f9 ("soc: fsl: qbman: Release the private memory node
reference") fixes the exact same leak in qbman_init_private_mem(): the
mem_node reference obtained via of_parse_phandle() /
of_find_compatible_node(). The __free(device_node) annotation covers
every path my v2 handled with the out_put label: the
of_reserved_mem_lookup() failure, the reg-property insertion errors
and the successful return.

Please drop my v2; your soc_fsl branch already carries the fix.

Thanks,
Zhao Feng



