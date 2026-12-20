Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6924E606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 07:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uuRzwrjv;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3Og5rqF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=; b=uuRzwrjvnYMyUK
	C+d+k7Na6y5/FE7A7I0e7QmDM/4Ikkoeo33fqJG3MZQqidzVq03B6gzW4wito1eHQNZBGNwuXpD4a
	WMj5vtUl9C6g3FWmM4h5JNVArVjwR08dC8kO1rNthd39PYWNCktQNh2mBDXmabKbQPJ5g4QgBmaC4
	jc+rC3OQFGTxi6RzmY1G4hTW/HwvhLZnqHOKf2sNwrVZkeYovkbUFBKvxY2HG1E0P/W7d2aUOsWPK
	4y0Q7aNdRjLs/VQn5yqR8WnwRmVWgYehqzQWy8zbAPtg5LMUhdva7JNaf3nlX0wGPXHS/1/a27MM6
	Bx8kp+sAG+BpSCw+B6GA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBGn-00000005nWQ-0Rdk;
	Sun, 20 Dec 2026 07:23:49 +0000
Received: from mail-yx2-x05.google.com ([2607:f8b0:4864:41::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfBGj-00000005nVp-37UO
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 07:23:47 +0000
Received: by mail-yx2-x05.google.com with SMTP id 00721157ae682-8b7d2817e9cso11567167b3.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 23:23:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751424; cv=none;
        d=google.com; s=arc-20260327;
        b=r37ugpC23ddyuBjhu45BPu4Bkji6WGxfKhgBPykFxQNGv+OkTbqmob4RwuMVgnmwvS
         1zdvzU9Gfzo5v758OC4/hnpzneD/XoVqt7BQCZt2YYoBKOl09bP6DJg840/5FakOMH4o
         d445ZVVI2y+W5nAaIoaOJdOAlVXg/uNO4OxdrNle7EG9Ti2HHA28UR16CGE/wYWLp2ZH
         4VTTBwVn49L1pBr3qZDDB8fUPv6+qA5IuyRbjcwhiWnAlO2keujLAm7YQmVA65EzyGLJ
         lUB68l2n/Lb+8oyjlyUddZjoCQkWlCLKrmyyLXugl4ZPqVpwx2fKHCMs2hPv31UoTyRN
         QJBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        fh=TSJDYM3hc0cQcNy/bE4NbYDpDB9+NGqcnAXskiyvxK4=;
        b=fKoX5G5uYDA3JIr1dgluVUizWGLR8rPxfZKKa/9SbG9IufzKXfNclASsUp4BRiT2J7
         PPOGLKdx6H0OqfV7BHLfWhZNOtGgnj/qlorADztO3KUViMhh4SW490lHkA6vNGJKBg6C
         h9PqogrPWUG+NtXiKuO2jzebE5j1hkhbYID0OsXDRG5W48sZqjuAqGc8HU+TF9VOvW32
         DDPB/DKZQTmvvIkq7ltFsd3sSybENyNlZtnNMjG1FCtGu8MAU4ZY9cVugimN20isFyD9
         Yj5DQ9YTzHy8tjXoad0+iMqOVmf9wUuV0YbJ3+paCwO3ZdD9gHrRaQ6guS3Yy2T2YsnX
         RpjQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751424; x=1798356224; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=T3Og5rqFSYT7hAcyvnPE6QSHMOpHNdcOK1ZIDjJfO7oUQx6PE9RuDZ+dj2KdFJXV4w
         YxSwATdEW9+pXKZUUrkmZVZ32PHr4lj9ayQZ5gGF7S23fTsnxMnT0TyYMbpjTjsJ4+TW
         gudqer1fXOMnzGwldhv8hGjNDTqH/+p3QsMg12O2soGcDRDZef7LSatRrnK36yuqhsV+
         QAwk64FGD2bcnRIGkhc6QYInaJTQWHC854wdQL7gKPAMFRv8VHVAabp5mq1Yk7T26Yj4
         LiBDXmDV1+lc+rany2ZEUxTc7+t+Cc8z8zl1J4upq30xVqQmc1ZgdVi+G1Kq53TESmI+
         wWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751424; x=1798356224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=eQILY01zZ9wu3UjxdSoy4e9v47O2SY7Z1B2/hkUMJO6nTh0ouTTITAkcUup9zfid+d
         ko2yOTlZ1KEiayi0FvLTptjRlaVgK4TylHSsmWRTkYz5afXuHsoziz3X/5GOrHHjB8C+
         xUnb7OqWmXF/DqmtuXY/I91NevHDIuf5y8E3Pdk0vuLoI9z03OZfIYxewrtXrl8bdPmk
         3FksegMpxtNudaXttS7izaluF7C4BWKrE5/yhM6cHxBG5yeEIFAMen4o1DgGNxXDOOPF
         kpBxAK/pa98bgJvRIVRT4l1/UVx60erdywrO4hpZfdRZ/1q/pau5AZhOGXmENbVrGAtj
         TVzg==
X-Forwarded-Encrypted: i=1; AL+hErGchbxNA1Pb4LRI1wftX+2jSDXS9Pam7DO3rtEWBDgMaCly2XpuOcZQIcr4b2t5GfGDgDlTjIyL29cmDOFI6HUu@lists.infradead.org
X-Gm-Message-State: AB4q+uEDkbd8SFbTfYvZ1CVs3wfFqEtM+3UhVtZnwBK+rxVrdQbqMDm9
	FXLxhKXp+B+ES5HQxcUxLC4q20DrY66IIWuz9/iUUM7zrnlRJXk3fnGwJD1ncq3UKmoPW9/Z9oY
	b/H/ujLDnPjc6vz0CRdqLOn7g0fIf13g=
X-Gm-Gg: AZFdTZdJ3fAgfeUSDarnost+ZqkaTT41Pv3cGA5TooAq5uEbkAp/JaObW268yD8K6C7
	V7CWH0W6zK6CLS1ZqN8O81EweZ7FWsZ8dpIXIiXapFTG/rtBstVPVwKJaHWZWWF8mrGvwmjiycO
	qTQL7lmJ0h9KAFPBatRDPJIm/iIgY3XQtZJUcYTIHDilmsdFrXr9+lmv8pqPv1Fv5vYL7pfLKWj
	qejXgEwhQZhEVS4gnsl+TIyQo/GZuLDLCH6BgFOls0yQSe6PY9DQ7seUnvmM+d9hjTwwIyDytmy
	t+OLmWADXi9S0zerlRqJLWHPvGImiZ0lqK9OuC3QbjM+R5LKpB5dPSIB0ktd0zibtpX97LJfKVW
	JTf+bxPOXGUevy89bOakbMEyEkNHLVWMHWEVQyhoEniGUcBbQ3KvNHlrnxF/CzO+GusRZuOCht/
	qtpnst
X-Received: by 2002:a05:690c:a845:10b0:8b4:e6b0:920b with SMTP id
 00721157ae682-8b8e327839fmr8710807b3.6.1797751424120; Sat, 19 Dec 2026
 23:23:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218164128.4065204-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:31 +0800
X-Gm-Features: Aa3M54rZ_4OJjVSw9nebCSB97piJooMNq4QFTTzVIM865G1qwSPcv0cD-8bOc5s
Message-ID: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_232345_877185_05BDDA06 
X-CRM114-Status: GOOD (  22.00  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> icc_node_add() can invoke the provider's set callback to synchronize the
> initial bandwidth. The Exynos callback updates priv->qos_req, but the
> request is currently registered only after the node is added. This makes
> the update fail and triggers a warning about an inactive PM QoS request
> when the provider is probed.
>
> Register the request before adding the node. If registration fails,
> destroy the newly created node directly, since it has not yet been added
> to the provider. Keep the existing cleanup for failures after node
> registration.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS=
 error path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/interconnect/samsung/exynos.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect=
/samsung/exynos.c
> index 00c81b7..107f5a9 100644
> --- a/drivers/interconnect/samsung/exynos.c
> +++ b/drivers/interconnect/samsung/exynos.c
> @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
>
>         icc_node->data =3D priv;
> -       icc_node_add(icc_node, provider);
>
>         /*
>          * Register a PM QoS request for the parent (devfreq) device.
> @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
>                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
>         if (ret < 0)
> -               goto err_node_del;
> +               goto err_node_destroy;
> +
> +       icc_node_add(icc_node, provider);
>
>         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
>         if (IS_ERR(icc_parent_node)) {
> @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_=
device *pdev)
>
>  err_pmqos_del:
>         dev_pm_qos_remove_request(&priv->qos_req);
> -err_node_del:
>         icc_nodes_remove(provider);
> +       return ret;
>
> +err_node_destroy:
> +       icc_node_destroy(pdev->id);
>         return ret;
>  }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.

