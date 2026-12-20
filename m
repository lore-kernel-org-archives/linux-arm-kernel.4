Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA592606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 11:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V5Te902J;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbUjKMo3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=; b=V5Te902J0rl2jh
	xNO3PgiyeVB/wY0ZGLvyOrm0rOVfbCesQvE/SQiqdAflLudBlGr1CYSnKdHxyQD+ldhjw9EluFmHp
	zGkArtNUqrtLv1FDeffdfGZnvI0DiphnQdrbA4iCAdormTzy/Hn7vD9jnSreIPZ6QtqER5IWtf/2j
	mVSsUgn7YAcjrLmQfXzSadnLoyOKKHyrWGmZ0081aMx9cXEwlIvzP0J40N7gobnFISP0iNEv2nEUE
	AIMoFDbnR99NSs7RJ7Ff58bwc2eVKasMs4oWcImYg4/obMTdlKagY+BMhj1S1rLDvZqVQsFg0M6B+
	ZN9rXr01wgCqovxApLDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEmF-000000066Zl-33oV;
	Sun, 20 Dec 2026 11:08:31 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEmD-000000066Yd-0z5O
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 11:08:30 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso34507a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 03:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764908; x=1798369708; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=TbUjKMo3SwXOWeJtqQ/T/1sCjZwvAhRWnn7uy83Kodd9+PBDX2uc9bUIRRepmfcrvJ
         Yo4yQAcaSME/D7/A6XnB2/vieUVsT1x8tSN+1cRuNy6CNyEdraHa15AXZL4izqBkS29N
         dQ526C+6FU8d+Go7wW2HVL1BPsA5HTwOrt847qQRCSaQR9594k8Un+jJ6BV5uB1LLTpn
         mfikEVmvN2uCuAvsRWh8Vogc5GHkOJVNFSYeulUdVJlliwg8E+/Bg/dos3r7jzGBcFEY
         bas+ZP1z71tvFoZB0wR1PwFxuPuJcK01kT9WIeT7zh2kKMrH5ilOw2KFIIqRy32fuZv4
         Dlpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764908; x=1798369708;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVKdQsNmk2W035XBlnLMKfnkAogBRpuSq7BHRZBqQFw=;
        b=xFxlOJ/KF8gvasLoDIjisuskvxG8Bp2Y5kODQVl+HtAI7KCh6p1uTXUX0VJv/FkzMn
         n7dLqEfHnv7Omd1ybYfhv5NuN90Qk1zCoQS0BAAhPVQeFeGaq9f2vWlORjYZdxmThp21
         +4l9BILU4SpFD6Q8DmHvogXimhQwDvoET2W27rMQpcA6RDlZd750btDQIDy/2vQOx7VL
         ZSO/OJrXddbN4gyl+VXbycLFx83+3X+Ftb21WufbE7KFivznY8kLySNbsQgR9nDb/qS7
         JdLVNPpMtBK1fziMLdEFhk094RLT5MOguwMFIR46teruamTV996yUSlAISX6w+tswdwM
         96YA==
X-Forwarded-Encrypted: i=1; AL+hErFhVC/vsxcIyosxytK23lq6lCoX+wcNjcntytrlgEeLvVE5pR9NMUEHEfvzsHyE+2yU/aeEkynxDBtWuCjr4wEy@lists.infradead.org
X-Gm-Message-State: AB4q+uE7EmenMmeg0Z38c+4xF2+9eSyYqzfsqN+mWn/7iKKGMNx/oOFh
	pjIV/IZxox2ap+Xuj3LfZc2eMb93IQcyy8WbPkbjHgEnr2lOoj0uTcC0
X-Gm-Gg: AZFdTZfQhhQnRKEvkKrASrcpNzbgAdyhpty6LXafrChdXDz7/Z/e7JgQwIopYXBjsF7
	oZkuR1nA6+931L2fNI7u45L0vPLvHOJR0mXyzQMG3pAjudKFcgyDRxlxdv9peVwCVKLs3ZUADxU
	pKZ2MZymwJEZdtuJ9yet7W0ejqIKyF2EtFrZE9fsh4qrTL1fa7kLbLmrl5KE6r7WbcGWop13wId
	sVszvURjAyxXNOsKom0sF9J7ZfbS2gOWjHcL6ZSH6UhETG0aDILz5DB1mDxeUh5bGT+GIcMVESh
	iDXEd3Whn26wam6Z49oSAeroUMabsiMH4w7lculhPvvTPLjX9Up7jOzp6QDxZVK83JYc+WxZCaT
	59Sw42uvC28eDEnCTf59ozk4wOetY75EzvQxBTUoTmZsJooip/2FK9lWYLQ+POEoZXBQcfuO/Dx
	6bTJ3HOagW7AKb3B1cdwFekikI3J8Mq/ZSHJ0Cr05n75J5SYnQmkwyWqwy9F9n+yQUrBAdT0LDk
	Y0tkgZLlG6muyAEZff+1EYNSwKE+SKy/WYMVynDLTWlB4/klh38w/IB/qpYNC3417Zze5nQDrRM
	q1u9LSZwpKryi2sK64H1IdFv8wkwdqOOSqNH2BA7E2+xGnm41G9UZlROT9wab9c=
X-Received: by 2002:a17:90a:2cf:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3b9b78bd12dmr2096696a91.0.1797764908563;
        Sun, 20 Dec 2026 03:08:28 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm3710154a91.10.2026.12.20.03.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:27 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com
Cc: tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org,
	hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:18 +0800
Message-ID: <20261220110818.47820-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
References: <20260921090808.336112-1-lgs201920130244@gmail.com> <90a604622a614a2de95820bdc73372a3e1d7fb41.camel@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_030829_280407_67D5248F 
X-CRM114-Status: GOOD (  12.12  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Nicolas,

On Tue, Sep 29, 2026 at 04:26:54PM -0400, Nicolas Dufresne wrote:
> > @@ -569,6 +571,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
> >  {
> >  	struct mtk_vcodec_dec_dev *dev = platform_get_drvdata(pdev);
> >  
> > +	if (dev->vdec_pdata->is_subdev_supported)
> > +		of_platform_depopulate(&pdev->dev);
> > +
> >  	destroy_workqueue(dev->decode_workqueue);
> 
> This was first for a reason, please keep first.

Good point -- queued decode work can still access the child hardware
subdevices until decode_workqueue and core_workqueue are drained.

I have sent a v2 rebased onto current mainline (after commit
ceb6e96122e1) that keeps the destroy_workqueue() calls first:
- in mtk_vcodec_dec_remove(), of_platform_depopulate() now runs after
  the workqueues are destroyed and v4l2_device_unregister() completes,
  paired as the subdev branch alongside pm_runtime_disable();
- in err_reg_cont, of_platform_depopulate() now runs after
  destroy_workqueue(dev->decode_workqueue) as well.

Thanks for the review,
Guangshuo

