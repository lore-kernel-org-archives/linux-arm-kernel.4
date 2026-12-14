Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA9A606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2fLUTAeT;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B3WuKKs9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=; b=2fLUTAeT1fcEAtIaWX/Zve2vA3
	vwivRtf80FSWcgJcCAL9r/HwdYmJfrKVyqAQShjGDi/sOEFyudjlX3VkXp4bETzC3ACnNKClW7LV+
	kgITH0EIcAx5BHO+yYwi9jmyFQAakdSf9WF12CQqJ8KHiYneypuhWkwQZDBm4XNu5FcNjhAAEfnhm
	wmhj69s6Mz4tQWCgQgxB+RH8QOR0R8xPpiuzZTH9khtXudtjR4UEpedWY6TVDY7xxpkXJXFlwreM8
	s0ggerU7wCTFD4AXjLk9vwvor9cstgEgToMH6mcJfExNhhEo1LRXuR9K0+dEmJHmzFyx7IIO6D4pR
	2qDFllww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Oq-00000006vZV-1O4t;
	Mon, 14 Dec 2026 09:31:16 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2Ol-00000006vVg-3AjB
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:31:14 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-49412eb1474so1704685f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797240669; x=1797845469; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=B3WuKKs9ukYQqUCTdQ8TT2h3Jzbo/93Pa/Q+T/eQDB0z/VOYrkdNB8nJ8eiL5rgDwc
         Uvo1O9/KbfRF68oUj5plAqCaFHAP73F3RsfqnIU9yyj2Y8G3fmITZlEc1BGrzZjif401
         4CVLIwbRxg6JRQuXxBcWB+9IhotmvR2FVcQ2kirtlNOATRKUoiAhbU6n6wwdc5ggAgRM
         K3hrOxARN6TjaKOpze952pchxe4tWfT/voRW81CzDYwlAqUZe97YXML2viRDVV8w5h4b
         BVLByjT+zljn3IhthurL/HnOUFw9XeP018+ADAa76V8RuqLDmvXLP6ej27uvvb1RTeh6
         zDag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240669; x=1797845469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=czQjduAkdYWUimhlPDMv5fUPTO9faKXjI3Xnw8eSU1s48m9FfxlyqQHj5MkqJavbfY
         yKYPZ9lZhyqP9AByZ1lCcPePiDNAFbqarIsnc/Wo9y3ZCPf3XYU+gC1EeVl4lHyBrV4g
         SlUtQeRZpMCA2CXJLTE/D2RnnelnS6DyJVCCMgrO/Vhr+a439vaJVRvP6vBNhGrTPDsR
         JDKjPEXAX+QSskG48HYPDzPlLTISVCsPHpkrxtHu5PmH6cnTSFFq3oyJmfzmiDtfCk1W
         qo5I+0yxOSSSBGtVGlgcYg5CdrbYVwJS/t3USv5TLWVLUCST5OozUPtQTlrT1pKvcIrE
         vZkQ==
X-Forwarded-Encrypted: i=1; AL+hErEpDVILNfVIeZAYtS1McOgmNYHNb67Ch+v6/C49uM/aQGwR9f8laNWEBm5h5ODmZtfeV+inBJMLrU+3rEaE5Rfa@lists.infradead.org
X-Gm-Message-State: AB4q+uFCOx86xKhoT7+ufSBT/6mtLRZZZ1rql+ExkeVjZS/UCMKzGWb7
	l0AVHF9m4tuq4H9A937AwALEKLiSubEdf6DoUZkECHXeFTQhW8sNconk6IKPTtNGNg==
X-Gm-Gg: AZFdTZfwKzw3zvkVaDedUWQLI50aKan1w09lcj+I5AGt7p9dnb/WJjeKpB51gm0sW2F
	cT/KhsbfIB+BUeorGJUPC8ovuKsOQzs+wRF5VFeFol0ptybppAmYlHFSxzyeg354pJ/DlhAdNLE
	GMKG4tslbEMfH5Z+0ua6LtjV25IJkbE46JxP6cwphPbt00wmn7aiq6XSZ+5F57ZOgaa635/3af4
	CAds/oAbcOChG38xMgW7OI5geQBemkHhVZoFbu4IarUI41iOlKhZXZIHtbkK5jSP4iBLflIE52m
	4DhHFP3PI+UyaCnphrDg3U8C88kWYKJCiHfokSRy1GAFsReKB5ehBrK+U8cAhRrS+VuBbLYV8Hk
	RRXlIJby4LvylZaVeDnGGEEu7xTCTYwOnxFrJmBSLhUcqdiY3wuo8iVDITzstiTLOFBl4891kEa
	e52fuH422UESL9QxTw9vCCnT93SPqvyp1D4m+cSG3rmW2S+Kw0mmRJeC6tC9IB07xIegfGipjdd
	u4lQ5abtXrQbkF0O8pJbjEzYCyxkzhiHfkrQNArmnPrGtmsACNFjipb0pyIvO+TShXqDQiC6WxF
	sDp/UEWltriM7GoqKQxvv5X1Bhi35Bmh+er1TXWt1JYoNsOsdw5QD0CyxGL/MMnd8F+lob8oJjm
	WCKVEKGkyqzAVprV9sFtxl+vyHN073EltHfujFEbAVx8=
X-Received: by 2002:a05:6000:2506:b0:4e5:5137:a620 with SMTP id ffacd0b85a97d-4e55137a795mr10179223f8f.19.1797240661387;
        Mon, 14 Dec 2026 01:31:01 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8203724f8f.13.2026.12.14.01.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:30:59 -0800 (PST)
Date: Mon, 14 Dec 2026 09:30:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <ax-3T4S_yZ1cfld9@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
 <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_013111_884320_6366D234 
X-CRM114-Status: GOOD (  30.26  )
X-Spam-Score: -14.2 (--------------)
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
X-Spam-Status: No, score=-11.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:54:13AM +0000, Fuad Tabba wrote:
> On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > > on the page and donating it to the guest. For a page in CMA or
> > > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > > holds its pin on the same folio, the migration fails and
> > > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > > That vCPU's KVM_RUN then fails.
> > > >
> > > > Rather than return to the guest to take the fault again, which would
> > > > repeat for as long as something else holds a reference to the page,
> > > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> > >
> > > It feels like we might as well take the write lock directly? The hypervisor
> > > abort path is serialized anyway.
> >
> > Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> > Which serialisation are you referring to?

  mmu_lock
    host_lock_component
       guest_lock_component

That's why I am not sure the read_lock before really changes anything.

> >
> > > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > > solution either?
> >
> > Yes, I think that's a better fix. If the VMM tries to map pinned memory
> > into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> > to stop making progress when it tries to fault it in, but that's on the
> > VMM and the system itself is fine.

I understood from a previous email that this problem could occur with thigs
outside of the VMM control. But now I realised that wouldn't make sense really
since the lock is current->mm.

-- 
Vincent
> 
> Ack.
> /fuad

