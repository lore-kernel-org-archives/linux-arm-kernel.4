Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C06606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 18:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=waHLoz2B;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kzDDJTMD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=; b=waHLoz2B6lVbmd1U8Z5BNV9P0J
	WEULwzs0pG8yTySb2wXemHOW1s3rS9Zmudem8XG5hxV41K94Ei1XTvykPIRaqb+uTHAmLwxK8Rm7l
	wwZzUKKcuNkFHtyXz7O/ie3xx40VHAIhRH9Fd/4BBmHZBTVHs1BRU2IQancMkPi7E+iP8F0teBv4T
	fBM6AgE8IdD874ayQ8Hh8voA9PFXAihYxLBAdtmiYEWvAXWbrUTz/Z4DzzwFiRra+D8NKlWLRunM4
	QziDCrBaUi6hUXdsz4jGX6We11G5t2orlzyiJ1BlnsMFJRjm7vuBj48KO+I9yhGjjCb46CoOq3Tj4
	xGCWKl0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRDk-0000000DzjW-3iVa;
	Wed, 23 Dec 2026 18:37:53 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgRDi-0000000DzjD-1WOB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 18:37:51 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-86649c36fa0so1897060a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 10:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798051069; cv=none;
        d=google.com; s=arc-20260327;
        b=DZCypKGoNYKMEPh9ruhwT/R1L50pSQR7fWxxpn+e2jKTtEE+Z5sGGVr6ZmonAa5CJH
         4N20iEp7grXJt7kpZJUvaAWtejqaSX6nebrJvSZLCrubdUerDXyWq3csA7M4GHmM6sbT
         P9sxDmWKk0O+5ECKrDmPmsYHA5aAFECsywYIQcJ4uhg87UD4wXNy8vU9rNmagrWlmo6F
         1tMnqr53/ALgw7SC3zNdK9481XgITp9wnJw46lSZklIah+A6GOBD6f2LXXSGsh/4lCiI
         yRt4v9q+3C4yg/ieatA/MIfp9nwrEL8gg/NVDmQSzld4Op464tsC9znhL4b5T6/p87/L
         nXJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        fh=T00v4w79p7lpFkQqE/lF2/dOO/0mkYoC7/T0nU+39dI=;
        b=EVxjAmogvmxVsgZQg5thpbn55+UG1xDGhcv+wXyni/nngnngiARS5JrKHQny85NhXu
         2fXyYtuUS0yqzZwWP4VdfW/GmzSIDDQrsTQQWvaX3QmbjFVy83LQ6xqUqVAK6+FZKlSn
         DJSSHkrlLboCkTQ5m1bEUnCMAS47ZKhuNBuNghEwuDiiTBUprvDar6NIHAkRzlAfmaFF
         SWaV4jdfT6Qih/tcYKpofx7TmDb4qzcr3PdwsEjNOcZGA4qCUOXUtTFsk4KoWEMMVGjn
         y/DA8ZXapbXH41JpRPCHQkJCJsBieT3eeMrk/Dr12RU/BcpUgKprOrwidj2HEi+eKrRL
         DYdQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798051069; x=1798655869; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=kzDDJTMDG9Jl3UmAG1zGwp4QLZyaXhSrtZ7LoW863gXNy8gfsF8a0z0FkshgPflenp
         AsI2soeZ2hahZrx1MMDdji8xobJCCs+iz3xdgLzp660ODuGpNN8csiNOm/IaCbiIT8M3
         w4sZOcaC1E/iXyw6+IfIuoc4L0Pw/wooXg7nTJUdAqZt3tf/sJwCo2QyTKe/ux2LcfBk
         JXBZbpfvYyu6sJILL1JJRlscgwxEA+GkeLD7H5yS6gaKXOWa2MQrQeSE+s0YBFbbRYBi
         IR/3rr0mM24I8tNJLmWxHonpYeUDxkFkWk/ibHT2zT6ICJ/HvqBAnzedVFGOO7zVflZS
         y5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051069; x=1798655869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=G3Sik2LOjM0btEYDL9EStSHVJRVUujrFjo2WkIRtN92jd6AoDwo3R3ay2bUYq6eeXY
         e56O0Lnu44fwB8QWNXAUlfOMclxr1p7wu3rk7hwgiIx6xRXD6jmNnnuJCcdx9DkOZqYQ
         OR/zleaTDn5ETGejv+O1zAQnfJoCtUCN7rjpAwvmDdpIgyQc0OzGXyq0/lvOhksylw8f
         zPqA3uc46ouwOBXkT9HarsmkUF9R0Nult4O1+RZMMy/wu9MA1sW5oB1NIbI1Xf6cfpRX
         wOlNe5caz9bTy2nZX7zb1ljcsLM14kCqtvph1LPnWBJJvyO4axRommG9tpq627nv4X0m
         FMog==
X-Forwarded-Encrypted: i=1; AL+hErE6yZCdOjtQU3OYtuFBNhNnlDnYd3YgTqdj4UZPzeTvjgpF7yr0s9Y/7NK2Au0fHXcFw7z3Q65oq5BysTXg/3Kg@lists.infradead.org
X-Gm-Message-State: AB4q+uFGx86qOpoCPwdYausNS8LPvn8WBtxrHJWUONP0NOL3RnOZU7uL
	ISo6rQrVXnlzBxTLxTsq6LQl4qeXoZVF8Vdn5viV9Mx1e3ll0ZhtWyL9xAIjQdJHofCHy29D9pm
	8au6AS0Crh5Wimxmu59ILTY7Gp4K9V40=
X-Gm-Gg: AZFdTZcSZv5qbkj05obYb9fGzqh9kZMYl3sOqMPK9hYHSyH11iVnJ/z5h8y+TonYI0T
	e78BCksxUNyXzEjr4xrNpqkR5ZRUC0U6MHsIpaIuMFxoHB9npt92iKjrwJ8/Bqeprp6lRUxTH5q
	7GbhDNiXKa0mdcuepaLXpf/EV74Qx+1UgAZmvEe3wwjYD3SkveRIctyBY6p8bC5RXJe1rqsVmUN
	XbLIWmmvMjmkt43nZ0EQTKpoTWsJCMuqRr8hIyHQSiMSqNLTX0bIkKLZ9Ue/6TqD1cxzawlvpNN
	iCTq+Vn72owuYwHCtCNH3Aqu3dzk2613ArAKvGonbXg0VcSdkURw1VHGX8clLwMkGJi1lkJ1/EF
	iFQ5WW4R5b3puvyhmlEgbMqNZcFxSDc3P+cpzqECAhhBcWJ8ZHAhIOJ8dsWIH
X-Received: by 2002:a05:6830:4c08:b0:7f9:555:1df0 with SMTP id
 46e09a7af769-866840229aamr4022397a34.12.1798051068955; Wed, 23 Dec 2026
 10:37:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com> <aypRUlGOmcN63u9-@willie-the-truck>
 <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
In-Reply-To: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 15:37:12 -0300
X-Gm-Features: Aa3M54o2s8NqT777s2KvoamlM1268mGdWjP4-wvSEFjGNUu5rT28BO1E7yHZw-k
Message-ID: <CANxzQdHwqY0p5Yd1Sy1jYUfadio5xTeV21xiXiQeyqkiOBe0Sw@mail.gmail.com>
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Val Packett <val@packett.cool>, linux-arm-kernel@lists.infradead.org, 
	iommu@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_103750_429360_66157070 
X-CRM114-Status: UNSURE (   7.45  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 02:03:45PM +0530, Bibek Kumar Patro wrote:
> Thanks Fabricio for catching this, and apologies for the mishap.

Hi Bibek,

No worries at all, and thanks for the quick fix!

I'd have been happy to test it, but the only board I have is a Moto X4
(SDM630), and its GPU has an SMMU-v2 rather than an SMMU-500, so
unfortunately I can't exercise this one.

Fabricio

