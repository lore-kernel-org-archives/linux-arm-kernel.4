Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324EA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 00:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qI/U7YJV;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f//FUn8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-Id:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=; b=qI/U7YJV1ZApU40m4RY3rEhzyV
	5wO1x1jwFAsGR/HXHxkOQ63ptJ+hiWTegNMEx2Ltiz0wCPhGiSkPhK6jQUAWgFRkEtlYLixZfyQjx
	X4RxsNllaahxTIYF+5o6wB7Pc6qYrWxYXmqX6atLPa+hgunbJjH7+7SlF8XNcnhlBbuIX3m7t9tl4
	XIZepmrmstE8MW/32b9h+CAVoJj4jLUzWJG7k9DUhVUV/PNa7zMUUIA+8ag/4ZBCeufqfTRBxOiWE
	XL5ls0/Ptz9ryLzsLuX3mrvQ4iEVwktxBgIlsb3uRLrXai4WyoLlG28YEQ8wekBPRKDBXMstxgnrg
	1sRxZbqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0Xy-0000000343L-4B7E;
	Sun, 06 Dec 2026 00:56:11 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa0Xv-0000000342y-2Mfs
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 00:56:09 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso261820b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 16:56:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796518566; x=1797123366; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=f//FUn8pn9ykj75WtheBiXDkgssGrtrlv1obXiUGpggfEYEsGbq4EvCPK6XElUwNuX
         3gcTxrfMtKQdt+Ax9LW7iE/pE69yyXYhjxgWjQ6GvPfoC8d1WXcg/svAh0mivf6Gyxp8
         gA3DKAMCZyensLOpTab7PdWDcHkSzeGxQnpFgbKzlYHHUoKaqUyROzY/Hl17wzY1NDdb
         GqF8eJuUaaGtNZXXT3yp+dywcsOx/KrEIcGCYwASpdbsIw+s5p9z3nouhIjjurSspbYR
         HLgYZsdpLE+tLdRXir2lxzZJp7jWFeeSpFU3KpTbvfVz+MRJ8bHDQ0Ab7xMrkdnBLq4r
         Yrmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796518566; x=1797123366;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrVxWffjNTHZmD9Ka3vmPKlGSpJacYJa5q3us2N7CkE=;
        b=Z8yrPAEGuywfzbqJwQKDf0Rn+G65SNMXEaK+x1WKlMfHgBUxGDGWx9wfN5Qqy0ZkuZ
         uBcCR/M9H23ZRpAY4/mngyMMM1P6y/Uaf0TQ0sfddEchgQyS95QOu/qOGciVR1MB+Ftt
         nT1xtMR6ohE/Fud1FjygjBG8czuE7kECVzDv7z1Khmh4Zv7986/48LzNa4EbGLbfb8ys
         V6YXw44TQcPA++YHwvDDIVdciR38WppZix749IwMU2SmIU44VfnUej2I9klk7Mhw3kfJ
         xphRRZlnXnh8Kk020YZrpxLqQCNDz7fZQ3RLOqVSz3orda/8/9pF9FXx+0HvPOLHgmVo
         +1bA==
X-Forwarded-Encrypted: i=1; AL+hErFMG2JZW+0drnF8J6rLae9s/pheheeXoP9a5XgMcoIS0QEOJ/XNsLEdd9hYf67O8oE7AyWqyftASKQimbwvP4sv@lists.infradead.org
X-Gm-Message-State: AB4q+uFSSa2f6/Z/59sjggEF6WFItJ6TdXRb4pIMh+fnVGyzK6bhD8fk
	hvFEV+ttldgFk1WSFLyluk3o+vZWfLzW9cMhRC4kkeLtuX18K6nGhk8j
X-Gm-Gg: AZFdTZefLJjK0H/UFxRVH54TW6wWwBxt1Hi7V+AIWHQLJn8v7ex+u1LCdUXg2ahbYm6
	KXG1F9sCIFdcyN62qY7O5qd8coXTw+rvcV8C0UHyTE1oban5bnH+BBPKj71Ioa0shLPCK7/9ClA
	EjaE0zir6Zc/7iEgk4B6E/BVRzBaL5qFZSob81/Dl824nuOCCX+n5kfekUeQCb6dZaeQImZj0D2
	vNna5dJOWxkZRqYOseLzUynfKydCEWsvJCapnKCGEPWVR/U2mVxoNAd9JF4wXoNSDL4dH+m5X1y
	2P0egTWVYaoj1cllqDQssKWR44J0inbp049JLYbU6QBrMsjxPzSQP0VN0GM6ro6ZR0cNINfcEwu
	YW5/3nmLXtb9nSGiibcyFc97qYokOroMjYIVikvTKsoGBZhilv84XjDt0TRiEQ04vS0Iv5rrW0J
	Hb5X9IODO8veSnFO1hYAtIRqqzIXKSAjlsfyxaWD/3hU0oPu7uo4d89Iev4p4FjNWQtDWGf901Y
	WwHcLOCY5myRx6dwcJUiyhE6xPlWkNWhUl7cPrB08GmU82GhhU+vbfl7o6SKBXVm+e3P+G5Sr+C
	NToy/pWd+xgloZsOIB5gthhsh8lfWL0E4iSfHQPUnEfk4ieVM9GitdGKRCyPmEmE8HGNuxAX5ew
	J7v7yCxRonhyy9OWyujOCd/PAC6AsvR9n/UhF8H2oGBQe
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr6232221a91.5.1796518565971;
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
Received: from ip-10-0-133-213.us-west-2.compute.internal (ec2-3-42-157-84.us-west-2.compute.amazonaws.com. [3.42.157.84])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616502ab2sm3118979a91.0.2026.12.05.16.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:56:05 -0800 (PST)
From: TAKANO Mitsuhiro <takano32@gmail.com>
To: Joe Wang <joe_wang@aspeedtech.com>
Cc: Neal Liu <neal_liu@aspeedtech.com>, Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>,
 Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>,
 linux-aspeed@lists.ozlabs.org, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 TAKANO Mitsuhiro <takano32@gmail.com>
Subject: Re: [PATCH] usb: gadget: aspeed_udc: validate pointers before
 dereferencing in ast_udc_ep_enable()
Date: Sun, 06 Dec 2026 00:56:04 +0000
Message-Id: <179651856449.2285.12959616748149535994@gmail.com>
In-Reply-To: <20261203072647.3026031-1-joe_wang@aspeedtech.com>
References: <20261128-b4-aspeed-udc-ep-enable-null-v1-1-26e41e0cd96b@gmail.com>
 <20261203072647.3026031-1-joe_wang@aspeedtech.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_165607_691639_ABFC6DBD 
X-CRM114-Status: UNSURE (   5.80  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Joe,

Thanks for checking and explaining the usb_ep_enable() guarantee in
udc/core.c. That makes sense -- please drop this patch.

Thanks,
Mitsuhiro

