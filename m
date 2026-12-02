Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B53D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 11:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mwFpz0V1;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LGj2YJqx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=; b=mwFpz0V1NHCiP2J+0rx8dCVXKI
	E1KFkW2yrMuux+eDDoA9GWW4oM7TwzTxU/pF92tFI3LrR7u7G+hEfOREbSgk290kySCDubYXioINL
	R93DBcgcx6yTJ+HeDXgJb3BRpIJ0Nf3xGj9v9fxuE8SQDCtHIhPxrH53uSsHczbGghFOO4IIkQwlo
	QlSeTa/SbGVKipYneX1bMAfxPw8ZFMkHWvMs7nbTeJPxKnc3HOHW0+nhAK5xno/GRRJvN+mHhOGVe
	Tz9Hb0aVRSxMGmQQb/NbDFHN9/7X6BWgnABKMzqsnpThhT57A6OX/FYUWaGQ5oOiF/8M1+hNfTcV/
	pO9aHPgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiZt-0000000BKBk-2yb0;
	Wed, 02 Dec 2026 11:32:49 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiZq-0000000BKAm-3B6g
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 11:32:48 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9153136a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 03:32:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211165; cv=none;
        d=google.com; s=arc-20260327;
        b=JKCk0O1GzuefZbNtyTZIYh6gi4cticJAz4OnMh47adRAoX17jGv0KJPRV/Qw2wmKby
         isZz3VZgOU5pavVNzBXJ8ujnYnuP65Nm97GSYQDXynjPKa6to2gUz5Frc0qv4k37WMuH
         xxq07BS873FO46ZHpXYi09y7cdLle1RQvbDqEgn2zDSlBIIVVlUpO9+lolSzeeQbu3MG
         x3sSVtBL9I+4fGAgZ9eECXA2IDvTzx8HGvf2CeG+cxn6+AAPcry38R9vfJuLzZxW9iOY
         4DE2RDCcgd4qDAIr0KoIXGnLDgH24yN/o6Qg3lLePM9BlckBJXASdrH/rF4LvD+VicM8
         hhGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        fh=xh0Q0Mb+gGyRLjNs/u+TBsSn0EBI2hBmUa6DRThDF0o=;
        b=F3zqaLArCuZL7NaIeJXA8/e7s45fMi1YVus3sso+8wCTKYOqYBzexpCDO/uq+rc2yg
         /voBAzadbeInxa3i/BdoKtf0hPXlV2li31AnwYU6BnAvrwErtj4LuJqPZO8rhSTs/Je9
         GgC7G7UvbBTpC1v9HeE8RJE1XMQLOwZTot8hLjy0S2nnppnWkPU1OkJgvypF9IM0ooNq
         U1TQDtLjUM/XpFMZaOz54SJ+XVYEbfRj3qjoh7b9Psz4Y+pWJL1oO04/9JVGStIivj0T
         6OVr04cW3cpxjbA1nNBI8mUdteRUBevweJOUdFu9wlJikz9+5KKQqLDnh4X5OhYUeHLF
         PgMA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796211165; x=1796815965; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=LGj2YJqxMnbD6eBsH7c4QY2Y/XbutkQ11SvW3gzX+OvocrAlFENyMnENfu+1BqiMlG
         ON6wRwZkd4+gnuOCrPPKEA8PUrntPEXNAyDle/nP9+pVx+V9145srVEuP2+fkSjGcADF
         bOcLczH20oVCUFj4RlGdWVdL9MKOiz9KugmeFrD4VatTkoows+oNnIG94p55KR0lvuct
         WrjjwbZ2gkBkZ2bcZUJ2fKUhUKZA5uhJ1mXbhLByWOjmj4zo9dkL0q92gvflKc+yQhAG
         KTs8G4azZ20k/qjcmqRFoTs8RQ1k7+ELpdDk3b2GPRHtX5pq3SLRkCn7P6GRTI1KDJiH
         OhIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211165; x=1796815965;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y5ggU/15zl78wqIwSwZWxjFIiuanNUciLtQaH0RvS+Q=;
        b=Bb/JQ0kT0P/Di7FvL7YP+mOpMsVdwE0L0V4h0ZNttxU0EWjgcn0nnr42NK6oclUqF/
         x9PabJ5+8kMFAv8prUPv9O6M72zhs2YubaOQ2J3hU5BeCPZmq/g8ZilzQPftIokHVWi/
         3dwTta3bSweHrws+40dxiACKMUt5BEP9Ejmuqq7L7ZRaK8cOri81qcgTlgRvtb3dQwL6
         d7skbJ3XMMeWi7RZUmToNxO0remiwrsZCuFD1AT3RTI0KvbS4f+OyGx3Hw5uZ/fD/UUy
         er+w7iEoFvRaYNQj7XYyhhAXatnAYvs9dQ0o3KFS0H06Cizv4979xwm6sYL9bZmznYM+
         Oi8A==
X-Forwarded-Encrypted: i=1; AL+hErFWKrhbCWSaIC0CBq4gcDn3xg46iWJ4B0NjBpzJMqTj+kcZIoNRdPMaDE5C1n6NDLBSo3YUY/8b5ArZAB8kbTIp@lists.infradead.org
X-Gm-Message-State: APuU4Z/su24WL9ccE0ERHNL9rTy3sMKq1JegkIUz+ty4zvQLyQ5f117y
	sjGgoo77bjlvZt7Q2Lx/iqLtjiHs/I1DZCnEzFntboJ8NSOWZ3LcYYRvLgRWnRxtIjLjMtUhi9u
	wySeh3HDmC8TcPI9ZAEaHqyMuAVtNuyV5HYwiJ1D6iQ==
X-Gm-Gg: AZFdTZcg7+8wkqyGpq21lEYot6C+F7wo3aM4cZIl5eB2k8Ok1vgoVUFYylN3DGXtIWz
	1HnGXLW/qJeU765cNcHe31AVunaqwXzcaa2zOIF0akRD2ELfcEQkHYXcIwl5zIVrHc/X091G8OA
	PwXYeYlDw+x281+XQth/iN4C2PvbnD4//EoFU6XA1Z7bGlQEBXAcoLqTjvVfVw5sVwX/MhqpzMo
	KsBa38kMkktgjo6GolgmO0TO6qWjF007/IYiX42mx/t5bTAQsLS5xyAEB8fRWw+2xWEDfDItznB
	ioIUV+Bn05jJtOkbyBWFoFGOIWjgI+g/CqIaQ6/bd+SID92gfzgr08YtMcx+Tll3wOkXTn81MA1
	x44H8MFCariMP3AgX874zhT6V3e9SZbkAXshgcaDtspa9gzm4j9p7opeebZHwqJX9+gX4ks8=
X-Received: by 2002:a05:6402:2422:b0:6bc:6c6b:350e with SMTP id
 4fb4d7f45d1cf-6bc6c6b3638mr1007642a12.19.1796211164704; Wed, 02 Dec 2026
 03:32:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com> <20261130225428.99361-6-irogers@google.com>
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Wed, 2 Dec 2026 11:32:33 +0000
X-Gm-Features: Aa3M54pSm28VwOm1mK0wBRDpbKsj1PSTRmhIP6OIaNEZZdTxpiW2WmIpnOz-m3A
Message-ID: <CADrjBPrJu-yUZgV9M0Cv6Ppbedd=Wcb50Za11TJgxZFPCz8pTg@mail.gmail.com>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
To: Ian Rogers <irogers@google.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, 
	Joy Chakraborty <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, 
	RD Babiera <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_033246_838239_74D79D3A 
X-CRM114-Status: GOOD (  16.51  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 22:54, Ian Rogers <irogers@google.com> wrote:
>
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>
> Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
> found with Clang's require_explicit_initialization attribute.
>
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

>  drivers/phy/phy-google-usb.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
> index 2acdb2b0e534..b820b1e34ad9 100644
> --- a/drivers/phy/phy-google-usb.c
> +++ b/drivers/phy/phy-google-usb.c
> @@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
>  static const struct phy_ops google_usb2_phy_ops = {
>         .init           = google_usb2_phy_init,
>         .exit           = google_usb2_phy_exit,
> +       .owner          = THIS_MODULE,
>  };
>
>  static int google_usb3_phy_init(struct phy *_phy)
> @@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
>         .init           = google_usb3_phy_init,
>         .exit           = google_usb3_phy_exit,
>         .power_on       = google_usb3_phy_power_on,
> +       .owner          = THIS_MODULE,
>  };
>
>  static struct phy *google_usb_phy_xlate(struct device *dev,
> --
> 2.56.1.839.g22a8290db9-goog
>

