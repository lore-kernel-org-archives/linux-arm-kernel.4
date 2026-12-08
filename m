Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDE1606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 16:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sOLOc5DA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mIqPUFnS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=; b=sOLOc5DA4Md8IM
	GuePagdXI+nUyRqPN+uFR7VgSyR15ONuVqEjpIHqRzfuyLIiHi+VZmt8UzJcmOcqN03LfXpt7NLwy
	ePPqRPCbhWs05gc2bqiJVYI90bVF34UvvhUi2pfeJCKA5AsxOVG1Mp4cmJ/auoX1GvoqMvJu/cCiF
	PSUZdn2pKvLtRRwyBe0Qw0jlpvbd8IDYNWZ7Ckx6RREx8eJhNZGU2OTVazqb5N+uV8WukM7xc2Wk0
	u+RbwyPwSATou3XdTudWnYlfiVYTqfu6qevSuLR1xeH5Uwt0k7P+WnLrL70HqsMTwN15d3YGPelPu
	WsXUeTVl/+//IGbHdsbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayEV-00000009fcL-4BYJ;
	Tue, 08 Dec 2026 16:40:04 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayEH-00000009fWp-1Ubn
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 16:40:02 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67db763cec7so18745d50.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 08:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747988; cv=none;
        d=google.com; s=arc-20260327;
        b=LbNoDME4OtXN9TJYt5Js0p7EQFhLxGIU263tZeya0lsZjIB4hIabhBndGfq6I3GLL7
         26wfrTiCm2xK05rojTS3lhhZ5IodN7OFUJsshuJULoTCWOXxiZe26gzYIblrVYI50bPb
         62OjnBPwMHt2lve1pzDSUwWYFqWdFhPAiw4BU2tKfQRpinDhoQcXVtMnvIIGBURvjvL8
         GJOK/4BNV6g+BbhuYL931sWuXYC9SKZV7oZHaVlveUrX3pOH9Q27zFuWndm14rOL1xfM
         Xfp3p/5V6TRsqTjKR9ih0pAKNismDekztMN9hXwLvq2yzd/G0oU78ho5JOSUSujNRJsN
         nCUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        fh=D+NNquc+ynV4A365Hv91Hu/Gqo/mye1MsODkeZX5O2s=;
        b=Uh1TJ0PVNon6ckz51cuG9DbP6oZ0EdyBZUSOD/pZgUfUmzFGApo3fyztwyPwyluLYn
         BLT8xeU2JT86ckB8aSV4d1uATo9Ngvzn9ayvI4KlvXedzUPEWlE9c3K0f62sTbm8qLwV
         oOpdDMBqjHuoY2Sub1WH8lBXu+SsrtqXQNx3nzhArUQMCN67Pvw9+4plCmGKibMDDj5n
         OoXFVhKWzme58pxAWDvchL6h5Uo53O8PUfhiElVk3Wb2GYxteamlG59Zg1LGiBCy6XUo
         mWrDOFiCI+Gu8NdzeVWMabcCtjQ/TUCgIqhB2jd5emln3d7z8JMPdLBkgNS/sk/2/2Bm
         OVEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747988; x=1797352788; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=mIqPUFnSuqJ7IgxQJI9Q4N6WNijFy705DZMve1vsDAH+HDcDeo6/G6pnhSvL+nvE2Q
         94fKGtq8Y8hvpjVseXK1PImXjoEIVDBQVxghH+gJ0ewxAlc/gNdhHqxPnrcPj+PWbLrq
         15nFWHQZuJGS5QhSb/jJcHTBx4r4Ssj+haNU2LlI555Mz+76JmZWE5V1S1sd0zpgidE5
         WBkrLAxpX5Smd6RZppwoYauaGAWA2ml2nnNObtGwGz3pZ0kET9Wh/QmwwMporfeJctv8
         NdS5/+1MEWzooccHJ7aFmWanM1bgDFuD/OOCkQd6t8zCmvcjssY1w6Z1dSsFdmjrKYAw
         SLjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747988; x=1797352788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=L1R153SdVJd/mU7zA9FRxBtx31Lf23wUATbdTg6jsE6fKiwl0IRLcRCrTn6yEktwz3
         20u82wy+MZ+FT9TaUF76w5678ng7xXWMK392uag7+NOPOBuRqHKLhKh+ksGDmasCZKQf
         mq1RdtrQweArOcEB/tKbIMsNLgj4bcT3vqMxDql+Wm2BMVhEHtniiuemIfdjkUa5nccR
         fZwkTY+TLwhgQWNZXbP4xUKfcIDm1Ol3QZ0y2d4liKzP7OV1OblNJdyjpA6umlxd49T/
         TjggwHpC7p6ua35k6AimIHIOr5sTk3yKGlOYEW1lHts5q6NRI8nxz40YULrMxLnhAFj6
         Z3Ng==
X-Forwarded-Encrypted: i=1; AL+hErFSwLrLcc7a+iQ4WwC07LtDRlcqDNdPESawGCA3vwkcF37PT/CWZ6ZMB02rXvqcduJJsJGBRX0+guZiQ7uJmjrC@lists.infradead.org
X-Gm-Message-State: AB4q+uHN7kkNh85vr2nfr5YJ05/W2Hju6EffDDmXkYoo7z4gcJR0uIV5
	oZqamaSBgIJCcasyEkUrQUYJfFS1vqrfpLs1hEHTATDPanXIxNzrO2YzA7pXSEW/1i6qwHKhTyG
	eLSzEGn2t4Swyss589ZaYI2+NB3uVJdg=
X-Gm-Gg: AZFdTZcC72il6aqWiT5TgP31lp3xBJdgLPpikhjCLm0jQCvD/VleHbwyXC9nVlukR7T
	waYn0mq2o6DzB9smjz3p4D3KFjz6Wc9TKmkNcV2/vOSnhISHmqwJHMGJpCqIrbCO0zpgjtMUgjD
	DFjaa695nhpQjZm0eXMuD+jlX/CX8Khsoj1Du4HhCEWIeLIywK8u72k+9IOaPbEk3Zkym63DNcu
	Qjk3T7s5z/5MiCRyBMUSPdlxFPF0KPG7MCGE6fW4f0bIY14U3wBZhUDD+89HLav4YKjNQ1ssciD
	Hc4G4g2STLQhNZUQxZe8I01Dh4O2fdXVd9BDMLVNpleISZEP97tggOdKtRvEwFGzpjJCcJW8Ahh
	1Idim/EqHewKlq2hVoDlA4IiCsA2DMtmZv0nGGZsiYWoVwe50SwjA+b1f8/PEMqXwOGzyTBn2Ox
	vVxcbSusCLacYYr88yqeLCBA+cTGUF62/6vTBCsb2TZyrFi5LUwi25mblv
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id
 956f58d0204a3-67f724cb681mr5276219d50.119.1796747987892; Tue, 08 Dec 2026
 08:39:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
In-Reply-To: <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:39:34 -0500
X-Gm-Features: Aa3M54oQHuKU0cLuGCMZFHMd-oBpSzqXXRDVd_g3iDof8lgiZfMehe3TjsdIRAA
Message-ID: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: DeQ <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_084000_932246_8F19A236 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Tue, Dec 8, 2026 at 11:28=E2=80=AFAM DeQ <dev@deq.rocks> wrote:
>
> > Sashiko flagged several problems with this set
>
> Hi Luiz,
>
> I am pretty sure we can ignore this mostly
> as Sachiko has no idea about the particularities
> of T2 Macs. Like hibernation will never work on these
> because of the T2 Bridge etc. Not sure about one
> or two things it points out though. Will
> check.

That is fair point, but you should address it with code comments so
nobody attempts to fix them later since sashiko will record them as
bugs if I merge without addressing them. Also, typically I only agree
to ignore low-severity issues; you must try to clear everything else
with Sashiko.

--=20
Luiz Augusto von Dentz

